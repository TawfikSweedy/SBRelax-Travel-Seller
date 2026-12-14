import 'package:equatable/equatable.dart';

enum CarDriveSystem { awd, fwd, rwd }

/// Registration and insurance papers. Seen only by the review team.
class CarDocuments extends Equatable {
  const CarDocuments({
    this.plateNumber = '',
    this.chassisNumber = '',
    this.registrationExpiry,
    this.registrationFront,
    this.registrationBack,
    this.insuranceTypeId,
    this.insuranceCompany = '',
    this.insuranceExpiry,
    this.insurancePolicy,
  });

  final String plateNumber;

  /// VIN, 17 characters.
  final String chassisNumber;
  final DateTime? registrationExpiry;

  /// File paths or URLs of the uploaded papers.
  final String? registrationFront;
  final String? registrationBack;
  final String? insuranceTypeId;
  final String insuranceCompany;
  final DateTime? insuranceExpiry;
  final String? insurancePolicy;

  @override
  List<Object?> get props => <Object?>[
        plateNumber,
        chassisNumber,
        registrationExpiry,
        registrationFront,
        registrationBack,
        insuranceTypeId,
        insuranceCompany,
        insuranceExpiry,
        insurancePolicy,
      ];
}

/// Everything about a car the seller can edit that the list card doesn't
/// show. Null on a [CarEntity] until the API sends it.
class CarListingDetails extends Equatable {
  const CarListingDetails({
    this.brandId,
    this.modelId,
    this.year,
    this.categoryId,
    this.doors,
    this.driveSystem,
    this.largeBags = 0,
    this.smallBags = 0,
    this.featureIds = const <String>[],
    this.weeklyDiscountPercent,
    this.monthlyDiscountPercent,
    this.depositRequired,
    this.depositAmountUsd,
    this.refundMethodId,
    this.refundTimelineId,
    this.withChauffeur,
    this.pickupOptionIds = const <String>[],
    this.deliveryFeeTypeId,
    this.city = '',
    this.country = '',
    this.documents = const CarDocuments(),
  });

  final String? brandId;
  final String? modelId;
  final int? year;
  final String? categoryId;
  final int? doors;
  final CarDriveSystem? driveSystem;
  final int largeBags;
  final int smallBags;
  final List<String> featureIds;
  final num? weeklyDiscountPercent;
  final num? monthlyDiscountPercent;
  final bool? depositRequired;
  final num? depositAmountUsd;
  final String? refundMethodId;
  final String? refundTimelineId;
  final bool? withChauffeur;
  final List<String> pickupOptionIds;
  final String? deliveryFeeTypeId;
  final String city;
  final String country;
  final CarDocuments documents;

  @override
  List<Object?> get props => <Object?>[
        brandId,
        modelId,
        year,
        categoryId,
        doors,
        driveSystem,
        largeBags,
        smallBags,
        featureIds,
        weeklyDiscountPercent,
        monthlyDiscountPercent,
        depositRequired,
        depositAmountUsd,
        refundMethodId,
        refundTimelineId,
        withChauffeur,
        pickupOptionIds,
        deliveryFeeTypeId,
        city,
        country,
        documents,
      ];
}
