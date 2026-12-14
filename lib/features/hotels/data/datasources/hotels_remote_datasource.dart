import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/data/models/hotel_model.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';

abstract class HotelsRemoteDataSource {
  Future<List<HotelEntity>> getHotels();

  Future<void> restoreHotel(String id);

  Future<void> deleteHotel(String id);

  Future<void> saveRoomInventory(List<HotelEntity> hotels);

  Future<void> createHotel(HotelDraft draft);

  Future<void> updateHotel(HotelDraft draft);
}

class HotelsRemoteDataSourceImpl implements HotelsRemoteDataSource {
  HotelsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove dummy data when real hotels APIs are ready.
  List<HotelEntity>? _dummyHotels;

  Future<bool> _isDummySession() async {
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    return token == 'dummy_access_token';
  }

  @override
  Future<List<HotelEntity>> getHotels() async {
    if (await _isDummySession()) {
      _dummyHotels ??= _initialDummyHotels();
      return List<HotelEntity>.from(_dummyHotels!);
    }

    final response = await dioClient.get(ApiEndpoints.hotels);
    final data = response.data is Map<String, dynamic>
        ? response.data['data'] as List?
        : null;
    return (data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(HotelModel.fromJson)
        .toList();
  }

  @override
  Future<void> restoreHotel(String id) async {
    if (await _isDummySession()) {
      _dummyHotels = (_dummyHotels ?? _initialDummyHotels())
          .map(
            (h) => h.id == id ? h.copyWith(status: HotelStatus.underReview) : h,
          )
          .toList();
      return;
    }

    await dioClient.post(ApiEndpoints.restoreHotel(id));
  }

  @override
  Future<void> deleteHotel(String id) async {
    if (await _isDummySession()) {
      _dummyHotels = (_dummyHotels ?? _initialDummyHotels())
          .where((h) => h.id != id)
          .toList();
      return;
    }

    await dioClient.delete(ApiEndpoints.hotel(id));
  }

  @override
  Future<void> saveRoomInventory(List<HotelEntity> hotels) async {
    if (await _isDummySession()) {
      final byId = <String, HotelEntity>{for (final h in hotels) h.id: h};
      _dummyHotels = (_dummyHotels ?? _initialDummyHotels())
          .map((h) => byId[h.id] ?? h)
          .toList();
      return;
    }

    await dioClient.patch(
      ApiEndpoints.hotelsInventory,
      data: <String, dynamic>{
        'hotels': hotels
            .map(
              (h) => <String, dynamic>{
                'id': h.id,
                'rooms': h.rooms
                    .map(
                      (r) => <String, dynamic>{
                        'id': r.id,
                        'availableRooms': r.availableRooms,
                      },
                    )
                    .toList(),
              },
            )
            .toList(),
      },
    );
  }

  @override
  Future<void> createHotel(HotelDraft draft) async {
    if (await _isDummySession()) {
      final id = 'new-${DateTime.now().microsecondsSinceEpoch}';
      final reference = id.hashCode.toRadixString(16).toUpperCase();
      _dummyHotels = <HotelEntity>[
        _hotelFromDraft(
          draft,
          id: id,
          referenceCode: 'SBH-${reference.padLeft(16, '0')}',
          status: HotelStatus.submitted,
        ),
        ...(_dummyHotels ?? _initialDummyHotels()),
      ];
      return;
    }

    await dioClient.post(
      ApiEndpoints.hotels,
      data: await _formData(draft),
    );
  }

  @override
  Future<void> updateHotel(HotelDraft draft) async {
    final id = draft.hotelId!;
    if (await _isDummySession()) {
      _dummyHotels = (_dummyHotels ?? _initialDummyHotels()).map((h) {
        if (h.id != id) return h;
        // Edits go back to the admins for review.
        return _hotelFromDraft(
          draft,
          id: id,
          referenceCode: h.referenceCode,
          status: HotelStatus.underReview,
          original: h,
        );
      }).toList();
      return;
    }

    await dioClient.put(ApiEndpoints.hotel(id), data: await _formData(draft));
  }

  // TODO(backend): confirm the field names of the create / update request.
  Future<FormData> _formData(HotelDraft draft) async {
    final newPhotos = draft.photos.where((p) => p.isNew);
    return FormData.fromMap(<String, dynamic>{
      'name': draft.name,
      'description': draft.description,
      'priceUsd': draft.priceUsd,
      'city': draft.city,
      'country': draft.country,
      'location': draft.location,
      'address': draft.address,
      'capacity': draft.capacity,
      'facilities': draft.facilityIds.toList(),
      'rooms': jsonEncode(
        draft.rooms
            .map(
              (r) => <String, dynamic>{
                if (r.existingId != null) 'id': r.existingId,
                'roomType': r.typeId,
                'roomTypeName': r.name,
                'pricePerNightUsd': r.pricePerNightUsd,
                'availableRooms': r.roomsCount,
                'maxGuests': r.maxGuests,
              },
            )
            .toList(),
      ),
      // Photos already on the server that the seller kept.
      'keptImages': draft.photos
          .where((p) => p.source == ListingPhotoSource.network)
          .map((p) => p.path)
          .toList(),
      'images': <MultipartFile>[
        for (final photo in newPhotos) await MultipartFile.fromFile(photo.path),
      ],
    });
  }

  HotelEntity _hotelFromDraft(
    HotelDraft draft, {
    required String id,
    required String referenceCode,
    required HotelStatus status,
    HotelEntity? original,
  }) {
    final gallery = draft.photos.map((p) => p.path).toList();
    return HotelModel(
      id: id,
      name: draft.name,
      location: draft.location,
      referenceCode: referenceCode,
      status: status,
      imagePath: gallery.isEmpty ? '' : gallery.first,
      isLocalAsset: true,
      viewsCount: original?.viewsCount ?? 0,
      messagesCount: original?.messagesCount ?? 0,
      rating: original?.rating ?? 0,
      priceUsd: draft.priceUsd,
      address: draft.address,
      description: draft.description,
      facilities: draft.facilityIds.toList(),
      galleryImages: gallery,
      capacity: draft.capacity,
      rooms: <RoomInventoryItemEntity>[
        for (var i = 0; i < draft.rooms.length; i++)
          RoomInventoryItemModel(
            id: draft.rooms[i].existingId ?? '$id-r$i',
            roomTypeName: draft.rooms[i].name,
            bookedTonight: draft.rooms[i].bookedTonight,
            availableRooms: draft.rooms[i].roomsCount,
            pricePerNightUsd: draft.rooms[i].pricePerNightUsd,
            maxGuests: draft.rooms[i].maxGuests,
          ),
      ],
    );
  }

  List<HotelEntity> _initialDummyHotels() {
    return const <HotelEntity>[
      HotelModel(
        id: '1',
        name: 'Intercontinental Amman',
        location: 'Amman · Jordan',
        referenceCode: 'SBH-4130941B0A56BF8B',
        status: HotelStatus.approved,
        imagePath: AssetPaths.hotelSample1,
        isLocalAsset: true,
        viewsCount: 15,
        messagesCount: 3,
        rating: 4.8,
        priceUsd: 120,
        capacity: 25,
        address:
            '5th Circle, Al-Kindi Street, Jabal Amman, Amman 11195, Jordan',
        description:
            'A modern and elegant hotel located in the heart of Amman, offering comfortable rooms, high-quality facilities, and excellent hospitality. The hotel provides a relaxing atmosphere with convenient access to major attractions, restaurants, and shopping areas.',
        facilities: <String>[
          'outdoor_pool',
          'beachfront',
          'smoking_rooms',
          'cafe',
          'bar',
          'private_beach_area',
          'free_wifi',
          'spa_wellness',
        ],
        galleryImages: <String>[
          AssetPaths.hotelSample1,
          AssetPaths.hotelSample2,
          AssetPaths.hotelSample3,
          AssetPaths.hotelSample1,
          AssetPaths.hotelSample2,
        ],
        rooms: <RoomInventoryItemEntity>[
          RoomInventoryItemModel(
            id: 'r1',
            roomTypeName: '1 King Bed',
            bookedTonight: 3,
            availableRooms: 10,
            pricePerNightUsd: 120,
            maxGuests: 2,
          ),
          RoomInventoryItemModel(
            id: 'r2',
            roomTypeName: '2 Single Beds',
            bookedTonight: 2,
            availableRooms: 6,
            pricePerNightUsd: 100,
            maxGuests: 2,
          ),
          RoomInventoryItemModel(
            id: 'r3',
            roomTypeName: 'Deluxe Room',
            bookedTonight: 1,
            availableRooms: 4,
            pricePerNightUsd: 180,
            maxGuests: 3,
          ),
        ],
      ),
      HotelModel(
        id: '2',
        name: 'Soneva Jani Resort',
        location: 'Muscat · Oman',
        referenceCode: 'SBH-E0A9AA9970511CD8',
        status: HotelStatus.underReview,
        imagePath: AssetPaths.hotelSample2,
        isLocalAsset: true,
        viewsCount: 8,
        messagesCount: 0,
        rating: 0,
        priceUsd: 320,
        address: 'Al Bustan Street, Muscat 114, Oman',
        description:
            'Luxury coastal resort overlooking the Sea of Oman with private suites, infinity pools, and world-class dining.',
        facilities: <String>[
          'outdoor_pool',
          'private_beach_area',
          'free_wifi',
          'spa_wellness',
        ],
        galleryImages: <String>[
          AssetPaths.hotelSample2,
          AssetPaths.hotelSample1,
          AssetPaths.hotelSample3,
        ],
        rooms: <RoomInventoryItemEntity>[
          RoomInventoryItemModel(
            id: 'r4',
            roomTypeName: 'Family Suite',
            bookedTonight: 1,
            availableRooms: 4,
            pricePerNightUsd: 350,
            maxGuests: 5,
          ),
          RoomInventoryItemModel(
            id: 'r5',
            roomTypeName: 'Studio Apartment',
            bookedTonight: 0,
            availableRooms: 2,
            pricePerNightUsd: 260,
            maxGuests: 2,
          ),
        ],
      ),
      HotelModel(
        id: '3',
        name: 'Elsafa Hotel',
        location: 'Khartoum · Sudan',
        referenceCode: 'SBH-D35BC1D3DCF6A84E',
        status: HotelStatus.rejected,
        imagePath: AssetPaths.hotelSample3,
        isLocalAsset: true,
        viewsCount: 12,
        messagesCount: 1,
        rating: 4.2,
        priceUsd: 95,
        adminNote: 'Please upload at least 5 clear photos of the rooms.',
        address: 'Nile Avenue, Khartoum, Sudan',
        description:
            'Comfortable business and family hotel with river views and central access.',
        facilities: <String>['free_wifi', 'cafe', 'smoking_rooms'],
        galleryImages: <String>[AssetPaths.hotelSample3],
        rooms: <RoomInventoryItemEntity>[],
      ),
      HotelModel(
        id: '4',
        name: 'Blue Lagoon Suites',
        location: 'Kigali · Rwanda',
        referenceCode: 'SBH-9F21AC07B4E2D311',
        status: HotelStatus.archived,
        imagePath: AssetPaths.hotelSample1,
        isLocalAsset: true,
        viewsCount: 4,
        messagesCount: 0,
        rating: 0,
        priceUsd: 80,
        address: 'KN 5 Rd, Kigali, Rwanda',
        description:
            'Boutique suites with quiet gardens, high-speed internet, and airport transfer.',
        facilities: <String>['free_wifi', 'bar'],
        galleryImages: <String>[AssetPaths.hotelSample1],
        rooms: <RoomInventoryItemEntity>[],
      ),
    ];
  }
}
