import 'package:equatable/equatable.dart';

enum HotelListingStatus {
  newSubmission,
  underReview,
  approved,
  rejected,
  archived
}

enum HotelDecision { approvePublish, putUnderReview, reject }

/// One hotel an agent submitted for publishing.
class HotelListingEntity extends Equatable {
  const HotelListingEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.roomsCount,
    required this.primaryRoomType,
    required this.highlights,
    required this.city,
    required this.country,
    required this.ownerName,
    required this.ownerPhone,
    required this.dailyPrice,
    required this.currency,
    required this.submittedAt,
    required this.status,
    this.statusNote,
  });

  final String id;
  final String name;
  final String imageUrl;
  final int roomsCount;
  final String primaryRoomType;

  /// Short facility tags for the card, e.g. "Beach", "Pool".
  final List<String> highlights;
  final String city;
  final String country;
  final String ownerName;
  final String ownerPhone;
  final num dailyPrice;
  final String currency;
  final DateTime submittedAt;
  final HotelListingStatus status;

  /// Why the listing is in its status, e.g. "Archived due to missing media".
  final String? statusNote;

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        imageUrl,
        roomsCount,
        primaryRoomType,
        highlights,
        city,
        country,
        ownerName,
        ownerPhone,
        dailyPrice,
        currency,
        submittedAt,
        status,
        statusNote,
      ];
}

/// Hotel Listings tab: counts plus every listing.
class HotelListingsOverviewEntity extends Equatable {
  const HotelListingsOverviewEntity({
    required this.total,
    required this.newSubmissions,
    required this.underReview,
    required this.approved,
    required this.rejected,
    required this.listings,
  });

  final int total;
  final int newSubmissions;
  final int underReview;
  final int approved;
  final int rejected;
  final List<HotelListingEntity> listings;

  @override
  List<Object?> get props => <Object?>[
        total,
        newSubmissions,
        underReview,
        approved,
        rejected,
        listings,
      ];
}

class HotelRoomTypeEntity extends Equatable {
  const HotelRoomTypeEntity({
    required this.name,
    required this.pricePerNight,
    required this.maxGuests,
    this.isPrimary = false,
  });

  final String name;
  final num pricePerNight;
  final int maxGuests;
  final bool isPrimary;

  @override
  List<Object?> get props =>
      <Object?>[name, pricePerNight, maxGuests, isPrimary];
}

class HotelOwnerEntity extends Equatable {
  const HotelOwnerEntity({
    required this.fullName,
    required this.nationality,
    required this.email,
    required this.phone,
    required this.accountName,
    required this.accountEmail,
  });

  final String fullName;
  final String nationality;
  final String email;
  final String phone;

  /// The seller account that submitted the hotel.
  final String accountName;
  final String accountEmail;

  @override
  List<Object?> get props =>
      <Object?>[fullName, nationality, email, phone, accountName, accountEmail];
}

class HotelListingDetailsEntity extends Equatable {
  const HotelListingDetailsEntity({
    required this.id,
    required this.reference,
    required this.name,
    required this.status,
    required this.submittedAt,
    required this.images,
    required this.description,
    required this.address,
    required this.country,
    required this.totalRooms,
    required this.primaryRoomType,
    required this.roomTypes,
    required this.featuredFacilities,
    required this.facilities,
    required this.owner,
    required this.proposedPrice,
    required this.currency,
    this.latitude,
    this.longitude,
    this.adminNotes = '',
  });

  final String id;
  final String reference;
  final String name;
  final HotelListingStatus status;
  final DateTime submittedAt;
  final List<String> images;
  final String description;
  final String address;
  final String country;
  final double? latitude;
  final double? longitude;
  final int totalRooms;
  final String primaryRoomType;
  final List<HotelRoomTypeEntity> roomTypes;

  /// Facilities the owner marked as highlights; shown first, in blue.
  final List<String> featuredFacilities;
  final List<String> facilities;
  final HotelOwnerEntity owner;
  final num proposedPrice;
  final String currency;
  final String adminNotes;

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        name,
        status,
        submittedAt,
        images,
        description,
        address,
        country,
        latitude,
        longitude,
        totalRooms,
        primaryRoomType,
        roomTypes,
        featuredFacilities,
        facilities,
        owner,
        proposedPrice,
        currency,
        adminNotes,
      ];
}
