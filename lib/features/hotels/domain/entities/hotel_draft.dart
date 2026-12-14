import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

export 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

/// One room type in the form.
class HotelRoomDraft extends Equatable {
  const HotelRoomDraft({
    required this.typeId,
    required this.name,
    this.pricePerNightUsd = 0,
    this.roomsCount = 1,
    this.maxGuests = 2,
    this.existingId,
    this.bookedTonight = 0,
  });

  /// Room type preset id, or the room name for types outside the presets.
  final String typeId;
  final String name;
  final num pricePerNightUsd;
  final int roomsCount;
  final int maxGuests;

  /// Server id when editing a room type that already exists.
  final String? existingId;

  /// Rooms of this type can't go below what is booked tonight.
  final int bookedTonight;

  int get minRooms => bookedTonight > 1 ? bookedTonight : 1;

  HotelRoomDraft copyWith({
    num? pricePerNightUsd,
    int? roomsCount,
    int? maxGuests,
  }) {
    return HotelRoomDraft(
      typeId: typeId,
      name: name,
      pricePerNightUsd: pricePerNightUsd ?? this.pricePerNightUsd,
      roomsCount: roomsCount ?? this.roomsCount,
      maxGuests: maxGuests ?? this.maxGuests,
      existingId: existingId,
      bookedTonight: bookedTonight,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        typeId,
        name,
        pricePerNightUsd,
        roomsCount,
        maxGuests,
        existingId,
        bookedTonight,
      ];
}

/// Everything the Add / Edit Hotel form submits.
class HotelDraft extends Equatable {
  const HotelDraft({
    required this.name,
    required this.description,
    required this.priceUsd,
    required this.city,
    required this.country,
    required this.address,
    required this.facilityIds,
    required this.capacity,
    required this.rooms,
    required this.photos,
    this.hotelId,
  });

  /// Set when editing an existing hotel.
  final String? hotelId;
  final String name;
  final String description;
  final num priceUsd;
  final String city;
  final String country;
  final String address;
  final Set<String> facilityIds;
  final int capacity;
  final List<HotelRoomDraft> rooms;
  final List<ListingPhoto> photos;

  bool get isEditing => hotelId != null;

  String get location => '$city · $country';

  @override
  List<Object?> get props => <Object?>[
        hotelId,
        name,
        description,
        priceUsd,
        city,
        country,
        address,
        facilityIds,
        capacity,
        rooms,
        photos,
      ];
}
