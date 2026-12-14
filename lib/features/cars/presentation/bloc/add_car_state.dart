import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_draft.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

enum AddCarStep { partnerInfo, specs, documents, photos }

enum AddCarSubmitStatus { idle, submitting, success, failure }

/// The papers uploaded on the Official Docs step.
enum CarDocumentSlot { registrationFront, registrationBack, insurancePolicy }

/// Marks a [AddCarState.copyWith] argument that was not passed, so a field
/// can also be cleared with null.
const Object _keep = Object();

class AddCarState extends Equatable {
  const AddCarState({
    this.carId,
    this.step = AddCarStep.partnerInfo,
    this.brandId,
    this.modelId,
    this.year,
    this.categoryId,
    this.description = '',
    this.transmission,
    this.doors,
    this.seats,
    this.driveSystem,
    this.largeBags = 0,
    this.smallBags = 0,
    this.fuelType,
    this.featureIds = const <String>{},
    this.price,
    this.weeklyDiscount,
    this.monthlyDiscount,
    this.depositRequired,
    this.depositAmount,
    this.refundMethodId,
    this.refundTimelineId,
    this.unlimitedMileage,
    this.mileageLimitKm,
    this.withChauffeur,
    this.pickupOptionIds = const <String>{},
    this.deliveryFeeTypeId,
    this.city = '',
    this.country = '',
    this.address = '',
    this.plateNumber = '',
    this.chassisNumber = '',
    this.registrationExpiry,
    this.registrationFront,
    this.registrationBack,
    this.insuranceTypeId,
    this.insuranceCompany = '',
    this.insuranceExpiry,
    this.insurancePolicy,
    this.photos = const <ListingPhoto>[],
    this.showErrors = false,
    this.submitStatus = AddCarSubmitStatus.idle,
    this.errorMessage,
    this.formVersion = 0,
  });

  static const int minPhotos = 5;
  static const int vinLength = 17;
  static const int maxBags = 10;

  /// Set when editing.
  final String? carId;
  final AddCarStep step;

  // Brand, model & year.
  final String? brandId;
  final String? modelId;
  final int? year;
  final String? categoryId;
  final String description;

  // Technical specs.
  final CarTransmission? transmission;
  final int? doors;
  final int? seats;
  final CarDriveSystem? driveSystem;
  final int largeBags;
  final int smallBags;
  final CarFuelType? fuelType;
  final Set<String> featureIds;

  // Pricing & terms.
  final num? price;
  final num? weeklyDiscount;
  final num? monthlyDiscount;
  final bool? depositRequired;
  final num? depositAmount;
  final String? refundMethodId;
  final String? refundTimelineId;
  final bool? unlimitedMileage;
  final int? mileageLimitKm;
  final bool? withChauffeur;
  final Set<String> pickupOptionIds;
  final String? deliveryFeeTypeId;
  final String city;
  final String country;
  final String address;

  // Official documents.
  final String plateNumber;
  final String chassisNumber;
  final DateTime? registrationExpiry;
  final String? registrationFront;
  final String? registrationBack;
  final String? insuranceTypeId;
  final String insuranceCompany;
  final DateTime? insuranceExpiry;
  final String? insurancePolicy;

  final List<ListingPhoto> photos;

  /// Errors show only after Next was pressed on this step.
  final bool showErrors;
  final AddCarSubmitStatus submitStatus;
  final String? errorMessage;

  /// Bumped by "Submit Another" so the form widgets start fresh.
  final int formVersion;

  bool get isEditing => carId != null;
  bool get isLastStep => step == AddCarStep.values.last;
  bool get isSubmitting => submitStatus == AddCarSubmitStatus.submitting;

  String? document(CarDocumentSlot slot) => switch (slot) {
        CarDocumentSlot.registrationFront => registrationFront,
        CarDocumentSlot.registrationBack => registrationBack,
        CarDocumentSlot.insurancePolicy => insurancePolicy,
      };

  /// "Toyota Land Cruiser 2023", from what is picked so far.
  String get displayTitle {
    final brand = CarCatalog.brand(brandId);
    final model = CarCatalog.model(brandId, modelId);
    return <String>[
      if (brand != null) brand.item.en,
      if (model != null) model.en,
      if (year != null) '$year',
    ].join(' ');
  }

  bool get offersDelivery => pickupOptionIds.contains(CarPickupIds.delivery);

  // --- Specs & pricing --------------------------------------------------------

  bool get isBrandInvalid => brandId == null;
  bool get isModelInvalid => modelId == null;
  bool get isYearInvalid => year == null;
  bool get isCategoryInvalid => categoryId == null;
  bool get isDescriptionInvalid => description.trim().isEmpty;
  bool get isIdentityInvalid =>
      isBrandInvalid || isModelInvalid || isYearInvalid || isCategoryInvalid;

  bool get isTransmissionInvalid => transmission == null;
  bool get isDoorsInvalid => doors == null;
  bool get isSeatsInvalid => seats == null;
  bool get isDriveInvalid => driveSystem == null;
  bool get isFuelInvalid => fuelType == null;
  bool get isTechnicalInvalid =>
      isTransmissionInvalid ||
      isDoorsInvalid ||
      isSeatsInvalid ||
      isDriveInvalid ||
      isFuelInvalid;

  bool get isPriceInvalid => price == null || price! <= 0;
  bool get isWeeklyDiscountInvalid => _badPercent(weeklyDiscount);
  bool get isMonthlyDiscountInvalid => _badPercent(monthlyDiscount);
  bool get isDepositChoiceInvalid => depositRequired == null;
  bool get isDepositAmountInvalid =>
      (depositRequired ?? false) &&
      (depositAmount == null || depositAmount! <= 0);
  bool get isRefundMethodInvalid =>
      (depositRequired ?? false) && refundMethodId == null;
  bool get isRefundTimelineInvalid =>
      (depositRequired ?? false) && refundTimelineId == null;
  bool get isMileageChoiceInvalid => unlimitedMileage == null;
  bool get isMileageLimitInvalid =>
      unlimitedMileage == false &&
      (mileageLimitKm == null || mileageLimitKm! <= 0);
  bool get isPricingInvalid =>
      isPriceInvalid ||
      isWeeklyDiscountInvalid ||
      isMonthlyDiscountInvalid ||
      isDepositChoiceInvalid ||
      isDepositAmountInvalid ||
      isRefundMethodInvalid ||
      isRefundTimelineInvalid ||
      isMileageChoiceInvalid ||
      isMileageLimitInvalid;

  bool get isChauffeurInvalid => withChauffeur == null;

  bool get isPickupInvalid => pickupOptionIds.isEmpty;
  bool get isDeliveryFeeInvalid => offersDelivery && deliveryFeeTypeId == null;
  bool get isHandoverInvalid => isPickupInvalid || isDeliveryFeeInvalid;

  bool get isLocationInvalid =>
      city.trim().isEmpty || country.trim().isEmpty || address.trim().isEmpty;

  // --- Official documents -----------------------------------------------------

  bool get isPlateInvalid => plateNumber.trim().isEmpty;
  bool get isChassisInvalid => !RegExp(r'^[A-HJ-NPR-Z0-9]{17}$')
      .hasMatch(chassisNumber.trim().toUpperCase());
  bool get isRegistrationExpiryInvalid => registrationExpiry == null;
  bool get isRegistrationFrontInvalid => registrationFront == null;
  bool get isRegistrationBackInvalid => registrationBack == null;
  bool get isInsuranceTypeInvalid => insuranceTypeId == null;
  bool get isInsuranceCompanyInvalid => insuranceCompany.trim().isEmpty;
  bool get isInsuranceExpiryInvalid => insuranceExpiry == null;
  bool get isInsurancePolicyInvalid => insurancePolicy == null;

  bool get hasTooFewPhotos => photos.length < minPhotos;

  bool isStepValid(AddCarStep step) => switch (step) {
        AddCarStep.partnerInfo => true,
        AddCarStep.specs => !(isIdentityInvalid ||
            isDescriptionInvalid ||
            isTechnicalInvalid ||
            isPricingInvalid ||
            isChauffeurInvalid ||
            isHandoverInvalid ||
            isLocationInvalid),
        AddCarStep.documents => !(isPlateInvalid ||
            isChassisInvalid ||
            isRegistrationExpiryInvalid ||
            isRegistrationFrontInvalid ||
            isRegistrationBackInvalid ||
            isInsuranceTypeInvalid ||
            isInsuranceCompanyInvalid ||
            isInsuranceExpiryInvalid ||
            isInsurancePolicyInvalid),
        AddCarStep.photos => !hasTooFewPhotos,
      };

  static bool _badPercent(num? value) =>
      value != null && (value < 0 || value >= 100);

  /// Only valid once every step is.
  CarDraft toDraft() {
    final deposit = depositRequired ?? false;
    return CarDraft(
      carId: carId,
      name: displayTitle,
      description: description.trim(),
      transmission: transmission!,
      seats: seats!,
      fuelType: fuelType!,
      pricePerDayUsd: price!,
      mileageLimitKm: (unlimitedMileage ?? true) ? null : mileageLimitKm,
      address: address.trim(),
      photos: photos,
      details: CarListingDetails(
        brandId: brandId,
        modelId: modelId,
        year: year,
        categoryId: categoryId,
        doors: doors,
        driveSystem: driveSystem,
        largeBags: largeBags,
        smallBags: smallBags,
        featureIds: CarCatalog.features
            .map((f) => f.id)
            .where(featureIds.contains)
            .toList(),
        weeklyDiscountPercent: weeklyDiscount,
        monthlyDiscountPercent: monthlyDiscount,
        depositRequired: deposit,
        depositAmountUsd: deposit ? depositAmount : null,
        refundMethodId: deposit ? refundMethodId : null,
        refundTimelineId: deposit ? refundTimelineId : null,
        withChauffeur: withChauffeur,
        pickupOptionIds: CarCatalog.pickupOptions
            .map((p) => p.id)
            .where(pickupOptionIds.contains)
            .toList(),
        deliveryFeeTypeId: offersDelivery ? deliveryFeeTypeId : null,
        city: city.trim(),
        country: country.trim(),
        documents: CarDocuments(
          plateNumber: plateNumber.trim(),
          chassisNumber: chassisNumber.trim().toUpperCase(),
          registrationExpiry: registrationExpiry,
          registrationFront: registrationFront,
          registrationBack: registrationBack,
          insuranceTypeId: insuranceTypeId,
          insuranceCompany: insuranceCompany.trim(),
          insuranceExpiry: insuranceExpiry,
          insurancePolicy: insurancePolicy,
        ),
      ),
    );
  }

  /// Nullable fields take [_keep] by default so null can clear them.
  AddCarState copyWith({
    AddCarStep? step,
    Object? brandId = _keep,
    Object? modelId = _keep,
    Object? year = _keep,
    Object? categoryId = _keep,
    String? description,
    Object? transmission = _keep,
    Object? doors = _keep,
    Object? seats = _keep,
    Object? driveSystem = _keep,
    int? largeBags,
    int? smallBags,
    Object? fuelType = _keep,
    Set<String>? featureIds,
    Object? price = _keep,
    Object? weeklyDiscount = _keep,
    Object? monthlyDiscount = _keep,
    Object? depositRequired = _keep,
    Object? depositAmount = _keep,
    Object? refundMethodId = _keep,
    Object? refundTimelineId = _keep,
    Object? unlimitedMileage = _keep,
    Object? mileageLimitKm = _keep,
    Object? withChauffeur = _keep,
    Set<String>? pickupOptionIds,
    Object? deliveryFeeTypeId = _keep,
    String? city,
    String? country,
    String? address,
    String? plateNumber,
    String? chassisNumber,
    Object? registrationExpiry = _keep,
    Object? registrationFront = _keep,
    Object? registrationBack = _keep,
    Object? insuranceTypeId = _keep,
    String? insuranceCompany,
    Object? insuranceExpiry = _keep,
    Object? insurancePolicy = _keep,
    List<ListingPhoto>? photos,
    bool? showErrors,
    AddCarSubmitStatus? submitStatus,
    String? errorMessage,
  }) {
    T? pick<T>(Object? value, T? current) =>
        identical(value, _keep) ? current : value as T?;

    return AddCarState(
      carId: carId,
      step: step ?? this.step,
      brandId: pick(brandId, this.brandId),
      modelId: pick(modelId, this.modelId),
      year: pick(year, this.year),
      categoryId: pick(categoryId, this.categoryId),
      description: description ?? this.description,
      transmission: pick(transmission, this.transmission),
      doors: pick(doors, this.doors),
      seats: pick(seats, this.seats),
      driveSystem: pick(driveSystem, this.driveSystem),
      largeBags: largeBags ?? this.largeBags,
      smallBags: smallBags ?? this.smallBags,
      fuelType: pick(fuelType, this.fuelType),
      featureIds: featureIds ?? this.featureIds,
      price: pick(price, this.price),
      weeklyDiscount: pick(weeklyDiscount, this.weeklyDiscount),
      monthlyDiscount: pick(monthlyDiscount, this.monthlyDiscount),
      depositRequired: pick(depositRequired, this.depositRequired),
      depositAmount: pick(depositAmount, this.depositAmount),
      refundMethodId: pick(refundMethodId, this.refundMethodId),
      refundTimelineId: pick(refundTimelineId, this.refundTimelineId),
      unlimitedMileage: pick(unlimitedMileage, this.unlimitedMileage),
      mileageLimitKm: pick(mileageLimitKm, this.mileageLimitKm),
      withChauffeur: pick(withChauffeur, this.withChauffeur),
      pickupOptionIds: pickupOptionIds ?? this.pickupOptionIds,
      deliveryFeeTypeId: pick(deliveryFeeTypeId, this.deliveryFeeTypeId),
      city: city ?? this.city,
      country: country ?? this.country,
      address: address ?? this.address,
      plateNumber: plateNumber ?? this.plateNumber,
      chassisNumber: chassisNumber ?? this.chassisNumber,
      registrationExpiry: pick(registrationExpiry, this.registrationExpiry),
      registrationFront: pick(registrationFront, this.registrationFront),
      registrationBack: pick(registrationBack, this.registrationBack),
      insuranceTypeId: pick(insuranceTypeId, this.insuranceTypeId),
      insuranceCompany: insuranceCompany ?? this.insuranceCompany,
      insuranceExpiry: pick(insuranceExpiry, this.insuranceExpiry),
      insurancePolicy: pick(insurancePolicy, this.insurancePolicy),
      photos: photos ?? this.photos,
      showErrors: showErrors ?? this.showErrors,
      submitStatus: submitStatus ?? this.submitStatus,
      // One-shot: dropped unless passed again.
      errorMessage: errorMessage,
      formVersion: formVersion,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        carId,
        step,
        brandId,
        modelId,
        year,
        categoryId,
        description,
        transmission,
        doors,
        seats,
        driveSystem,
        largeBags,
        smallBags,
        fuelType,
        featureIds,
        price,
        weeklyDiscount,
        monthlyDiscount,
        depositRequired,
        depositAmount,
        refundMethodId,
        refundTimelineId,
        unlimitedMileage,
        mileageLimitKm,
        withChauffeur,
        pickupOptionIds,
        deliveryFeeTypeId,
        city,
        country,
        address,
        plateNumber,
        chassisNumber,
        registrationExpiry,
        registrationFront,
        registrationBack,
        insuranceTypeId,
        insuranceCompany,
        insuranceExpiry,
        insurancePolicy,
        photos,
        showErrors,
        submitStatus,
        errorMessage,
        formVersion,
      ];
}
