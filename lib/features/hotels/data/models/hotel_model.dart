import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';

class RoomInventoryItemModel extends RoomInventoryItemEntity {
  const RoomInventoryItemModel({
    required super.id,
    required super.roomTypeName,
    required super.bookedTonight,
    required super.availableRooms,
    super.pricePerNightUsd,
    super.maxGuests,
  });

  factory RoomInventoryItemModel.fromJson(Map<String, dynamic> json) {
    return RoomInventoryItemModel(
      id: json['id']?.toString() ?? '',
      roomTypeName: json['roomTypeName']?.toString() ?? '',
      bookedTonight: (json['bookedTonight'] as num?)?.toInt() ?? 0,
      availableRooms: (json['availableRooms'] as num?)?.toInt() ?? 0,
      pricePerNightUsd: (json['pricePerNightUsd'] as num?) ?? 0,
      maxGuests: (json['maxGuests'] as num?)?.toInt() ?? 2,
    );
  }
}

class HotelModel extends HotelEntity {
  const HotelModel({
    required super.id,
    required super.name,
    required super.location,
    required super.referenceCode,
    required super.status,
    required super.imagePath,
    required super.viewsCount,
    required super.messagesCount,
    required super.rating,
    required super.priceUsd,
    required super.address,
    required super.description,
    required super.facilities,
    required super.rooms,
    super.isLocalAsset,
    super.adminNote,
    super.galleryImages,
    super.capacity,
  });

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    final rawImage = json['imageUrl']?.toString() ?? '';
    final imagePath = rawImage.startsWith('http') || rawImage.isEmpty
        ? rawImage
        : '${ApiEndpoints.imageBaseUrl}$rawImage';

    final rawGallery = json['galleryImages'] as List? ?? const <dynamic>[];
    final gallery = rawGallery
        .map((e) => e.toString())
        .map(
          (path) => path.startsWith('http') || path.isEmpty
              ? path
              : '${ApiEndpoints.imageBaseUrl}$path',
        )
        .toList();

    final rawFacilities = json['facilities'] as List? ?? const <dynamic>[];
    final facilities = rawFacilities.map((e) => e.toString()).toList();

    final rawRooms = json['rooms'] as List? ?? const <dynamic>[];
    final rooms = rawRooms
        .whereType<Map<String, dynamic>>()
        .map(RoomInventoryItemModel.fromJson)
        .toList();

    return HotelModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      referenceCode: json['referenceCode']?.toString() ?? '',
      status: _parseStatus(json['status']?.toString()),
      imagePath: imagePath,
      viewsCount: (json['viewsCount'] as num?)?.toInt() ?? 0,
      messagesCount: (json['messagesCount'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      priceUsd: (json['priceUsd'] as num?) ?? 0,
      adminNote: json['adminNote']?.toString(),
      address: json['address']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      facilities: facilities,
      galleryImages: gallery,
      rooms: rooms,
      capacity: (json['capacity'] as num?)?.toInt(),
    );
  }

  static HotelStatus _parseStatus(String? value) {
    switch (value?.toLowerCase()) {
      case 'approved':
        return HotelStatus.approved;
      case 'submitted':
        return HotelStatus.submitted;
      case 'rejected':
        return HotelStatus.rejected;
      case 'archived':
        return HotelStatus.archived;
      default:
        return HotelStatus.underReview;
    }
  }
}
