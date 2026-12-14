import 'package:equatable/equatable.dart';

enum HotelStatus {
  approved,
  underReview,
  submitted,
  rejected,
  archived,
}

class RoomInventoryItemEntity extends Equatable {
  const RoomInventoryItemEntity({
    required this.id,
    required this.roomTypeName,
    required this.bookedTonight,
    required this.availableRooms,
    this.pricePerNightUsd = 0,
    this.maxGuests = 2,
  });

  final String id;
  final String roomTypeName;
  final int bookedTonight;

  /// Rooms of this type.
  final int availableRooms;
  final num pricePerNightUsd;
  final int maxGuests;

  RoomInventoryItemEntity copyWith({
    int? availableRooms,
  }) {
    return RoomInventoryItemEntity(
      id: id,
      roomTypeName: roomTypeName,
      bookedTonight: bookedTonight,
      availableRooms: availableRooms ?? this.availableRooms,
      pricePerNightUsd: pricePerNightUsd,
      maxGuests: maxGuests,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        roomTypeName,
        bookedTonight,
        availableRooms,
        pricePerNightUsd,
        maxGuests,
      ];
}

class HotelEntity extends Equatable {
  const HotelEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.referenceCode,
    required this.status,
    required this.imagePath,
    required this.viewsCount,
    required this.messagesCount,
    required this.rating,
    required this.priceUsd,
    required this.address,
    required this.description,
    required this.facilities,
    required this.rooms,
    this.isLocalAsset = false,
    this.adminNote,
    this.galleryImages = const <String>[],
    this.capacity,
  });

  final String id;
  final String name;
  final String location;
  final String referenceCode;
  final HotelStatus status;
  final String imagePath;
  final bool isLocalAsset;
  final int viewsCount;
  final int messagesCount;
  final double rating;
  final num priceUsd;
  final String? adminNote;
  final String address;
  final String description;
  final List<String> facilities;
  final List<String> galleryImages;
  final List<RoomInventoryItemEntity> rooms;

  /// Total rooms in the hotel; null when the server did not send it.
  final int? capacity;

  int get totalRooms =>
      rooms.fold<int>(0, (sum, item) => sum + item.availableRooms);

  HotelEntity copyWith({
    HotelStatus? status,
    List<RoomInventoryItemEntity>? rooms,
  }) {
    return HotelEntity(
      id: id,
      name: name,
      location: location,
      referenceCode: referenceCode,
      status: status ?? this.status,
      imagePath: imagePath,
      isLocalAsset: isLocalAsset,
      viewsCount: viewsCount,
      messagesCount: messagesCount,
      rating: rating,
      priceUsd: priceUsd,
      adminNote: adminNote,
      address: address,
      description: description,
      facilities: facilities,
      galleryImages: galleryImages,
      rooms: rooms ?? this.rooms,
      capacity: capacity,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        location,
        referenceCode,
        status,
        imagePath,
        isLocalAsset,
        viewsCount,
        messagesCount,
        rating,
        priceUsd,
        adminNote,
        address,
        description,
        facilities,
        galleryImages,
        rooms,
        capacity,
      ];
}
