import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';

class CarModel extends CarEntity {
  const CarModel({
    required super.id,
    required super.name,
    required super.location,
    required super.referenceCode,
    required super.status,
    required super.imagePath,
    required super.transmission,
    required super.seats,
    required super.fuelType,
    required super.pricePerDayUsd,
    required super.rating,
    required super.address,
    required super.description,
    super.isLocalAsset,
    super.adminNote,
    super.galleryImages,
    super.hasAirConditioning,
    super.checkedBags,
    super.mileageLimitKm,
    super.supplierName,
    super.supplierLogoPath,
    super.details,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    final rawGallery = json['galleryImages'] as List? ?? const <dynamic>[];
    final supplier = json['supplier'] is Map<String, dynamic>
        ? json['supplier'] as Map<String, dynamic>
        : const <String, dynamic>{};
    final logo = _absoluteUrl(supplier['logoUrl']?.toString() ?? '');

    return CarModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      referenceCode: json['referenceCode']?.toString() ?? '',
      status: _parseStatus(json['status']?.toString()),
      imagePath: _absoluteUrl(json['imageUrl']?.toString() ?? ''),
      transmission: json['transmission']?.toString().toLowerCase() == 'manual'
          ? CarTransmission.manual
          : CarTransmission.automatic,
      seats: (json['seats'] as num?)?.toInt() ?? 0,
      fuelType: _parseFuel(json['fuelType']?.toString()),
      pricePerDayUsd: (json['pricePerDayUsd'] as num?) ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      adminNote: json['adminNote']?.toString(),
      galleryImages: rawGallery
          .map((e) => _absoluteUrl(e.toString()))
          .where((e) => e.isNotEmpty)
          .toList(),
      hasAirConditioning: json['hasAirConditioning'] == true,
      checkedBags: (json['checkedBags'] as num?)?.toInt() ?? 0,
      mileageLimitKm: (json['mileageLimitKm'] as num?)?.toInt(),
      supplierName: supplier['name']?.toString() ?? '',
      supplierLogoPath: logo.isEmpty ? null : logo,
      address: json['address']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      details: _parseDetails(json),
    );
  }

  // TODO(backend): confirm where the API puts the edit-only fields.
  static CarListingDetails? _parseDetails(Map<String, dynamic> json) {
    if (json['brand'] == null && json['plateNumber'] == null) return null;

    String? text(String key) {
      final value = json[key]?.toString();
      return value == null || value.isEmpty ? null : value;
    }

    int? integer(String key) => (json[key] as num?)?.toInt();
    DateTime? date(String key) => DateTime.tryParse(text(key) ?? '');
    String? file(String key) {
      final value = text(key);
      return value == null ? null : _absoluteUrl(value);
    }

    List<String> ids(String key) => (json[key] as List? ?? const <dynamic>[])
        .map((e) => e.toString())
        .toList();

    return CarListingDetails(
      brandId: text('brand'),
      modelId: text('model'),
      year: integer('year'),
      categoryId: text('category'),
      doors: integer('doors'),
      driveSystem: switch (text('driveSystem')?.toLowerCase()) {
        'awd' => CarDriveSystem.awd,
        'fwd' => CarDriveSystem.fwd,
        'rwd' => CarDriveSystem.rwd,
        _ => null,
      },
      largeBags: integer('largeBags') ?? integer('checkedBags') ?? 0,
      smallBags: integer('smallBags') ?? 0,
      featureIds: ids('features'),
      weeklyDiscountPercent: json['weeklyDiscountPercent'] as num?,
      monthlyDiscountPercent: json['monthlyDiscountPercent'] as num?,
      depositRequired: json['depositRequired'] as bool?,
      depositAmountUsd: json['depositAmountUsd'] as num?,
      refundMethodId: text('refundMethod'),
      refundTimelineId: text('refundTimeline'),
      withChauffeur: json['withChauffeur'] as bool?,
      pickupOptionIds: ids('pickupOptions'),
      deliveryFeeTypeId: text('deliveryFeeType'),
      city: text('city') ?? '',
      country: text('country') ?? '',
      documents: CarDocuments(
        plateNumber: text('plateNumber') ?? '',
        chassisNumber: text('chassisNumber') ?? '',
        registrationExpiry: date('registrationExpiry'),
        registrationFront: file('registrationFrontUrl'),
        registrationBack: file('registrationBackUrl'),
        insuranceTypeId: text('insuranceType'),
        insuranceCompany: text('insuranceCompany') ?? '',
        insuranceExpiry: date('insuranceExpiry'),
        insurancePolicy: file('insurancePolicyUrl'),
      ),
    );
  }

  static String _absoluteUrl(String path) =>
      path.isEmpty || path.startsWith('http')
          ? path
          : '${ApiEndpoints.imageBaseUrl}$path';

  static CarStatus _parseStatus(String? value) {
    switch (value?.toLowerCase()) {
      case 'approved':
        return CarStatus.approved;
      case 'submitted':
        return CarStatus.submitted;
      case 'rejected':
        return CarStatus.rejected;
      case 'archived':
        return CarStatus.archived;
      default:
        return CarStatus.underReview;
    }
  }

  static CarFuelType _parseFuel(String? value) {
    switch (value?.toLowerCase()) {
      case 'diesel':
        return CarFuelType.diesel;
      case 'hybrid':
        return CarFuelType.hybrid;
      case 'electric':
        return CarFuelType.electric;
      default:
        return CarFuelType.petrol;
    }
  }
}
