import 'package:equatable/equatable.dart';

enum TouristPlaceCategory { mainAttraction, historical, nature }

/// A spot in the "Tourist Places & Trips" directory.
class TouristPlaceEntity extends Equatable {
  const TouristPlaceEntity({
    required this.id,
    required this.name,
    required this.country,
    required this.city,
    required this.category,
    required this.ticketPrice,
    required this.currency,
    required this.visitingHours,
    required this.duration,
    required this.isActive,
    required this.isFeatured,
    required this.imageUrl,
    this.localName,
  });

  final String id;
  final String name;

  /// The name in the place's own language, e.g. Arabic.
  final String? localName;
  final String country;

  /// e.g. "Giza / Cairo".
  final String city;
  final TouristPlaceCategory category;
  final num ticketPrice;
  final String currency;

  /// As the API sends it, e.g. "08:00 AM - 05:00 PM".
  final String visitingHours;

  /// As the API sends it, e.g. "3-4 hours".
  final String duration;
  final bool isActive;
  final bool isFeatured;
  final String imageUrl;

  bool get isFree => ticketPrice == 0;

  TouristPlaceEntity copyWith({bool? isActive}) => TouristPlaceEntity(
        id: id,
        name: name,
        localName: localName,
        country: country,
        city: city,
        category: category,
        ticketPrice: ticketPrice,
        currency: currency,
        visitingHours: visitingHours,
        duration: duration,
        isActive: isActive ?? this.isActive,
        isFeatured: isFeatured,
        imageUrl: imageUrl,
      );

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        localName,
        country,
        city,
        category,
        ticketPrice,
        currency,
        visitingHours,
        duration,
        isActive,
        isFeatured,
        imageUrl,
      ];
}

/// The directory and the countries it covers, places or not.
class TouristPlacesOverviewEntity extends Equatable {
  const TouristPlacesOverviewEntity({
    required this.places,
    required this.countries,
  });

  final List<TouristPlaceEntity> places;

  /// Countries open for places, e.g. Tanzania with none yet.
  final List<String> countries;

  int get featuredCount => places.where((p) => p.isFeatured).length;

  int get freeEntryCount => places.where((p) => p.isFree).length;

  int placesIn(String country) =>
      places.where((p) => p.country == country).length;

  TouristPlacesOverviewEntity copyWith({List<TouristPlaceEntity>? places}) =>
      TouristPlacesOverviewEntity(
        places: places ?? this.places,
        countries: countries,
      );

  @override
  List<Object?> get props => <Object?>[places, countries];
}

/// Everything on the place's "View Details" page.
class TouristPlaceDetailsEntity extends Equatable {
  const TouristPlaceDetailsEntity({
    required this.place,
    required this.description,
    required this.address,
    required this.bestTimeToVisit,
    required this.amenities,
    this.rating,
    this.reviewsCount = 0,
    this.latitude,
    this.longitude,
  });

  final TouristPlaceEntity place;
  final String description;
  final String address;
  final String bestTimeToVisit;
  final List<String> amenities;
  final double? rating;
  final int reviewsCount;
  final double? latitude;
  final double? longitude;

  @override
  List<Object?> get props => <Object?>[
        place,
        description,
        address,
        bestTimeToVisit,
        amenities,
        rating,
        reviewsCount,
        latitude,
        longitude,
      ];
}
