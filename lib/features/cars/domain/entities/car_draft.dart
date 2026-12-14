import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

/// What the Add / Edit Car form sends.
class CarDraft extends Equatable {
  const CarDraft({
    required this.name,
    required this.description,
    required this.transmission,
    required this.seats,
    required this.fuelType,
    required this.pricePerDayUsd,
    required this.mileageLimitKm,
    required this.address,
    required this.details,
    required this.photos,
    this.carId,
  });

  /// Set when editing.
  final String? carId;

  /// "Brand Model Year", built from [details].
  final String name;
  final String description;
  final CarTransmission transmission;
  final int seats;
  final CarFuelType fuelType;
  final num pricePerDayUsd;

  /// Kilometres a day; null means unlimited.
  final int? mileageLimitKm;
  final String address;
  final CarListingDetails details;
  final List<ListingPhoto> photos;

  bool get isEditing => carId != null;

  String get location => '${details.city} · ${details.country}';

  @override
  List<Object?> get props => <Object?>[
        carId,
        name,
        description,
        transmission,
        seats,
        fuelType,
        pricePerDayUsd,
        mileageLimitKm,
        address,
        details,
        photos,
      ];
}
