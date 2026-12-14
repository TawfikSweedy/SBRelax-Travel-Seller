import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/cars/data/models/car_model.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_draft.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

abstract class CarsRemoteDataSource {
  Future<List<CarEntity>> getCars();

  Future<void> restoreCar(String id);

  Future<void> deleteCar(String id);

  Future<void> createCar(CarDraft draft);

  Future<void> updateCar(CarDraft draft);
}

class CarsRemoteDataSourceImpl implements CarsRemoteDataSource {
  CarsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove dummy data when real cars APIs are ready.
  List<CarEntity>? _dummyCars;

  Future<bool> _isDummySession() async {
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    return token == 'dummy_access_token';
  }

  @override
  Future<List<CarEntity>> getCars() async {
    if (await _isDummySession()) {
      _dummyCars ??= _initialDummyCars();
      return List<CarEntity>.from(_dummyCars!);
    }

    final response = await dioClient.get(ApiEndpoints.cars);
    final data = response.data is Map<String, dynamic>
        ? response.data['data'] as List?
        : null;
    return (data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(CarModel.fromJson)
        .toList();
  }

  @override
  Future<void> restoreCar(String id) async {
    if (await _isDummySession()) {
      _dummyCars = (_dummyCars ?? _initialDummyCars())
          .map(
            (c) => c.id == id ? c.copyWith(status: CarStatus.underReview) : c,
          )
          .toList();
      return;
    }

    await dioClient.post(ApiEndpoints.restoreCar(id));
  }

  @override
  Future<void> deleteCar(String id) async {
    if (await _isDummySession()) {
      _dummyCars =
          (_dummyCars ?? _initialDummyCars()).where((c) => c.id != id).toList();
      return;
    }

    await dioClient.delete(ApiEndpoints.car(id));
  }

  @override
  Future<void> createCar(CarDraft draft) async {
    if (await _isDummySession()) {
      final id = 'new-${DateTime.now().microsecondsSinceEpoch}';
      final reference = id.hashCode.toRadixString(16).toUpperCase();
      _dummyCars = <CarEntity>[
        _carFromDraft(
          draft,
          id: id,
          referenceCode: 'SBC-${reference.padLeft(16, '0')}',
          status: CarStatus.submitted,
        ),
        ...(_dummyCars ?? _initialDummyCars()),
      ];
      return;
    }

    await dioClient.post(ApiEndpoints.cars, data: await _formData(draft));
  }

  @override
  Future<void> updateCar(CarDraft draft) async {
    final id = draft.carId!;
    if (await _isDummySession()) {
      _dummyCars = (_dummyCars ?? _initialDummyCars()).map((c) {
        if (c.id != id) return c;
        // Edits go back to the admins for review.
        return _carFromDraft(
          draft,
          id: id,
          referenceCode: c.referenceCode,
          status: CarStatus.underReview,
          original: c,
        );
      }).toList();
      return;
    }

    await dioClient.put(ApiEndpoints.car(id), data: await _formData(draft));
  }

  // TODO(backend): confirm the field names of the create / update request.
  Future<FormData> _formData(CarDraft draft) async {
    final d = draft.details;
    final docs = d.documents;
    final newPhotos = draft.photos.where((p) => p.isNew);

    return FormData.fromMap(<String, dynamic>{
      'name': draft.name,
      'description': draft.description,
      'brand': d.brandId,
      'model': d.modelId,
      'year': d.year,
      'category': d.categoryId,
      'transmission': draft.transmission.name,
      'doors': d.doors,
      'seats': draft.seats,
      'driveSystem': d.driveSystem?.name,
      'largeBags': d.largeBags,
      'smallBags': d.smallBags,
      'fuelType': draft.fuelType.name,
      'features': d.featureIds,
      'pricePerDayUsd': draft.pricePerDayUsd,
      if (d.weeklyDiscountPercent != null)
        'weeklyDiscountPercent': d.weeklyDiscountPercent,
      if (d.monthlyDiscountPercent != null)
        'monthlyDiscountPercent': d.monthlyDiscountPercent,
      'depositRequired': d.depositRequired ?? false,
      if (d.depositRequired ?? false) ...<String, dynamic>{
        'depositAmountUsd': d.depositAmountUsd,
        'refundMethod': d.refundMethodId,
        'refundTimeline': d.refundTimelineId,
      },
      'unlimitedMileage': draft.mileageLimitKm == null,
      if (draft.mileageLimitKm != null) 'mileageLimitKm': draft.mileageLimitKm,
      'withChauffeur': d.withChauffeur ?? false,
      'pickupOptions': d.pickupOptionIds,
      if (d.deliveryFeeTypeId != null) 'deliveryFeeType': d.deliveryFeeTypeId,
      'city': d.city,
      'country': d.country,
      'location': draft.location,
      'address': draft.address,
      'plateNumber': docs.plateNumber,
      'chassisNumber': docs.chassisNumber,
      'registrationExpiry': docs.registrationExpiry?.toIso8601String(),
      'insuranceType': docs.insuranceTypeId,
      'insuranceCompany': docs.insuranceCompany,
      'insuranceExpiry': docs.insuranceExpiry?.toIso8601String(),
      ...await _document('registrationFront', docs.registrationFront),
      ...await _document('registrationBack', docs.registrationBack),
      ...await _document('insurancePolicy', docs.insurancePolicy),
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

  /// A new file is uploaded; one already on the server is sent as its URL.
  Future<Map<String, dynamic>> _document(String key, String? path) async {
    if (path == null) return const <String, dynamic>{};
    final file = ListingPhoto.fromPath(path);
    return <String, dynamic>{
      if (file.isNew)
        key: await MultipartFile.fromFile(path)
      else
        '${key}Url': path,
    };
  }

  CarEntity _carFromDraft(
    CarDraft draft, {
    required String id,
    required String referenceCode,
    required CarStatus status,
    CarEntity? original,
  }) {
    final images = draft.photos.map((p) => p.path).toList();
    final cover = draft.photos.isEmpty ? null : draft.photos.first;
    return CarModel(
      id: id,
      name: draft.name,
      location: draft.location,
      referenceCode: referenceCode,
      status: status,
      imagePath: cover?.path ?? '',
      isLocalAsset: cover?.source == ListingPhotoSource.asset,
      transmission: draft.transmission,
      seats: draft.seats,
      fuelType: draft.fuelType,
      pricePerDayUsd: draft.pricePerDayUsd,
      rating: original?.rating ?? 0,
      galleryImages: images,
      hasAirConditioning: draft.details.featureIds.contains('dual_ac') ||
          (original?.hasAirConditioning ?? true),
      checkedBags: draft.details.largeBags,
      mileageLimitKm: draft.mileageLimitKm,
      supplierName: original?.supplierName ?? '',
      supplierLogoPath: original?.supplierLogoPath,
      address: draft.address,
      description: draft.description,
      details: draft.details,
    );
  }

  List<CarEntity> _initialDummyCars() {
    const description =
        'A comfortable and reliable car, ideal for city trips and long '
        'drives. Well maintained, fully insured and cleaned before every '
        'rental, with free cancellation up to 24 hours before pick-up.';
    const gallery = <String>[
      AssetPaths.carGallery1,
      AssetPaths.carGallery2,
      AssetPaths.carGallery3,
      AssetPaths.carGallery4,
      AssetPaths.carGallery1,
    ];
    // Sample papers so the Edit form opens complete.
    CarDocuments papers(String plate, String vin) => CarDocuments(
          plateNumber: plate,
          chassisNumber: vin,
          registrationExpiry: DateTime(2027, 6, 30),
          registrationFront: AssetPaths.carGallery2,
          registrationBack: AssetPaths.carGallery3,
          insuranceTypeId: 'comprehensive',
          insuranceCompany: 'Oman Insurance Co.',
          insuranceExpiry: DateTime(2027, 3, 31),
          insurancePolicy: AssetPaths.carGallery4,
        );

    return <CarEntity>[
      CarModel(
        id: '1',
        name: 'Toyota Land Cruiser 2023',
        location: 'Muscat · Oman',
        referenceCode: 'SBC-7A21F0C9D3E4B812',
        status: CarStatus.approved,
        imagePath: AssetPaths.carSample1,
        isLocalAsset: true,
        transmission: CarTransmission.automatic,
        seats: 7,
        fuelType: CarFuelType.petrol,
        pricePerDayUsd: 95,
        rating: 4.8,
        galleryImages: gallery,
        hasAirConditioning: true,
        checkedBags: 4,
        mileageLimitKm: 300,
        supplierName: 'Sixt Company',
        supplierLogoPath: AssetPaths.supplierLogoSample,
        address: 'Muscat International Airport, Arrivals Hall, Muscat, Oman',
        description: description,
        details: CarListingDetails(
          brandId: 'toyota',
          modelId: 'land_cruiser',
          year: 2023,
          categoryId: 'suv',
          doors: 5,
          driveSystem: CarDriveSystem.awd,
          largeBags: 4,
          smallBags: 2,
          featureIds: const <String>[
            'gps',
            'bluetooth',
            'dual_ac',
            'rear_camera',
          ],
          weeklyDiscountPercent: 10,
          monthlyDiscountPercent: 20,
          depositRequired: true,
          depositAmountUsd: 300,
          refundMethodId: 'original_payment',
          refundTimelineId: 'within_7_days',
          withChauffeur: true,
          pickupOptionIds: const <String>['airport', 'delivery'],
          deliveryFeeTypeId: 'free',
          city: 'Muscat',
          country: 'Oman',
          documents: papers('MCT 4521', 'JTMHV05J904123456'),
        ),
      ),
      CarModel(
        id: '2',
        name: 'Hyundai Elantra 2022',
        location: 'Amman · Jordan',
        referenceCode: 'SBC-0F44AB19E7C2D560',
        status: CarStatus.underReview,
        imagePath: AssetPaths.carSample2,
        isLocalAsset: true,
        transmission: CarTransmission.automatic,
        seats: 5,
        fuelType: CarFuelType.petrol,
        pricePerDayUsd: 40,
        rating: 4.5,
        galleryImages: const <String>[AssetPaths.carSample2],
        hasAirConditioning: true,
        checkedBags: 2,
        mileageLimitKm: 250,
        supplierName: 'Sixt Company',
        supplierLogoPath: AssetPaths.supplierLogoSample,
        address: '5th Circle, Zahran Street, Amman, Jordan',
        description: description,
        details: CarListingDetails(
          brandId: 'hyundai',
          modelId: 'elantra',
          year: 2022,
          categoryId: 'sedan',
          doors: 4,
          driveSystem: CarDriveSystem.fwd,
          largeBags: 2,
          smallBags: 1,
          featureIds: const <String>['bluetooth', 'carplay'],
          depositRequired: false,
          withChauffeur: false,
          pickupOptionIds: const <String>['branch'],
          city: 'Amman',
          country: 'Jordan',
          documents: papers('12-34567', 'KMHD841CBNU123456'),
        ),
      ),
      CarModel(
        id: '3',
        name: 'Kia Sportage 2021',
        location: 'Kigali · Rwanda',
        referenceCode: 'SBC-B9E3C1077DA4F2A8',
        status: CarStatus.rejected,
        imagePath: AssetPaths.carSample3,
        isLocalAsset: true,
        transmission: CarTransmission.manual,
        seats: 5,
        fuelType: CarFuelType.diesel,
        pricePerDayUsd: 55,
        rating: 4.1,
        adminNote: 'Vehicle registration document is expired. '
            'Please upload a valid copy.',
        galleryImages: const <String>[AssetPaths.carSample3],
        hasAirConditioning: true,
        checkedBags: 3,
        supplierName: 'Sixt Company',
        supplierLogoPath: AssetPaths.supplierLogoSample,
        address: 'KN 5 Rd, Kigali, Rwanda',
        description: description,
        details: CarListingDetails(
          brandId: 'kia',
          modelId: 'sportage',
          year: 2021,
          categoryId: 'suv',
          doors: 5,
          driveSystem: CarDriveSystem.awd,
          largeBags: 3,
          smallBags: 2,
          featureIds: const <String>['bluetooth', 'rear_camera'],
          depositRequired: true,
          depositAmountUsd: 150,
          refundMethodId: 'cash',
          refundTimelineId: 'on_return',
          withChauffeur: false,
          pickupOptionIds: const <String>['branch', 'airport'],
          city: 'Kigali',
          country: 'Rwanda',
          documents: papers('RAD 512 B', 'KNAPU81BDM7123456'),
        ),
      ),
      CarModel(
        id: '4',
        name: 'Mercedes C200 2020',
        location: 'Khartoum · Sudan',
        referenceCode: 'SBC-55D0E2AF1C83B97E',
        status: CarStatus.submitted,
        imagePath: AssetPaths.carSample4,
        isLocalAsset: true,
        transmission: CarTransmission.automatic,
        seats: 5,
        fuelType: CarFuelType.petrol,
        pricePerDayUsd: 120,
        rating: 4.6,
        galleryImages: gallery,
        hasAirConditioning: true,
        checkedBags: 4,
        mileageLimitKm: 300,
        supplierName: 'Sixt Company',
        supplierLogoPath: AssetPaths.supplierLogoSample,
        address: 'Africa Street, Khartoum, Sudan',
        description: description,
        details: CarListingDetails(
          brandId: 'mercedes',
          modelId: 'c200',
          year: 2020,
          categoryId: 'luxury',
          doors: 4,
          driveSystem: CarDriveSystem.rwd,
          largeBags: 4,
          smallBags: 1,
          featureIds: const <String>['gps', 'leather_seats', 'keyless'],
          monthlyDiscountPercent: 15,
          depositRequired: true,
          depositAmountUsd: 500,
          refundMethodId: 'bank_transfer',
          refundTimelineId: 'within_14_days',
          withChauffeur: true,
          pickupOptionIds: const <String>['airport', 'branch', 'delivery'],
          deliveryFeeTypeId: 'fixed',
          city: 'Khartoum',
          country: 'Sudan',
          documents: papers('KH 7788', 'WDD2050421R123456'),
        ),
      ),
    ];
  }
}
