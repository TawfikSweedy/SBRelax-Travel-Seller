import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_listing_details.dart';

export 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_listing_details.dart';

enum CarStatus {
  approved,
  underReview,
  submitted,
  rejected,
  archived,
}

enum CarTransmission { automatic, manual }

enum CarFuelType { petrol, diesel, hybrid, electric }

class CarEntity extends Equatable {
  const CarEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.referenceCode,
    required this.status,
    required this.imagePath,
    required this.transmission,
    required this.seats,
    required this.fuelType,
    required this.pricePerDayUsd,
    required this.rating,
    required this.address,
    required this.description,
    this.isLocalAsset = false,
    this.adminNote,
    this.galleryImages = const <String>[],
    this.hasAirConditioning = false,
    this.checkedBags = 0,
    this.mileageLimitKm,
    this.supplierName = '',
    this.supplierLogoPath,
    this.details,
  });

  final String id;
  final String name;
  final String location;
  final String referenceCode;
  final CarStatus status;
  final String imagePath;
  final bool isLocalAsset;
  final CarTransmission transmission;
  final int seats;
  final CarFuelType fuelType;
  final num pricePerDayUsd;
  final double rating;
  final String? adminNote;
  final List<String> galleryImages;
  final bool hasAirConditioning;
  final int checkedBags;

  /// Kilometres allowed a day; null means unlimited.
  final int? mileageLimitKm;
  final String supplierName;
  final String? supplierLogoPath;
  final String address;
  final String description;

  /// Data only the Edit form needs.
  final CarListingDetails? details;

  CarEntity copyWith({CarStatus? status}) {
    return CarEntity(
      id: id,
      name: name,
      location: location,
      referenceCode: referenceCode,
      status: status ?? this.status,
      imagePath: imagePath,
      isLocalAsset: isLocalAsset,
      transmission: transmission,
      seats: seats,
      fuelType: fuelType,
      pricePerDayUsd: pricePerDayUsd,
      rating: rating,
      adminNote: adminNote,
      galleryImages: galleryImages,
      hasAirConditioning: hasAirConditioning,
      checkedBags: checkedBags,
      mileageLimitKm: mileageLimitKm,
      supplierName: supplierName,
      supplierLogoPath: supplierLogoPath,
      address: address,
      description: description,
      details: details,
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
        transmission,
        seats,
        fuelType,
        pricePerDayUsd,
        rating,
        adminNote,
        galleryImages,
        hasAirConditioning,
        checkedBags,
        mileageLimitKm,
        supplierName,
        supplierLogoPath,
        address,
        description,
        details,
      ];
}
