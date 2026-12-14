import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

abstract class AddCarEvent extends Equatable {
  const AddCarEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

/// Picking another brand clears the model.
class AddCarBrandChanged extends AddCarEvent {
  const AddCarBrandChanged(this.brandId);

  final String brandId;

  @override
  List<Object?> get props => <Object?>[brandId];
}

class AddCarModelChanged extends AddCarEvent {
  const AddCarModelChanged(this.modelId);

  final String modelId;

  @override
  List<Object?> get props => <Object?>[modelId];
}

class AddCarYearChanged extends AddCarEvent {
  const AddCarYearChanged(this.year);

  final int year;

  @override
  List<Object?> get props => <Object?>[year];
}

class AddCarCategoryChanged extends AddCarEvent {
  const AddCarCategoryChanged(this.categoryId);

  final String categoryId;

  @override
  List<Object?> get props => <Object?>[categoryId];
}

class AddCarDescriptionChanged extends AddCarEvent {
  const AddCarDescriptionChanged(this.description);

  final String description;

  @override
  List<Object?> get props => <Object?>[description];
}

class AddCarTransmissionChanged extends AddCarEvent {
  const AddCarTransmissionChanged(this.transmission);

  final CarTransmission transmission;

  @override
  List<Object?> get props => <Object?>[transmission];
}

class AddCarDoorsChanged extends AddCarEvent {
  const AddCarDoorsChanged(this.doors);

  final int doors;

  @override
  List<Object?> get props => <Object?>[doors];
}

class AddCarSeatsChanged extends AddCarEvent {
  const AddCarSeatsChanged(this.seats);

  final int seats;

  @override
  List<Object?> get props => <Object?>[seats];
}

class AddCarDriveSystemChanged extends AddCarEvent {
  const AddCarDriveSystemChanged(this.driveSystem);

  final CarDriveSystem driveSystem;

  @override
  List<Object?> get props => <Object?>[driveSystem];
}

class AddCarLargeBagsChanged extends AddCarEvent {
  const AddCarLargeBagsChanged(this.delta);

  final int delta;

  @override
  List<Object?> get props => <Object?>[delta];
}

class AddCarSmallBagsChanged extends AddCarEvent {
  const AddCarSmallBagsChanged(this.delta);

  final int delta;

  @override
  List<Object?> get props => <Object?>[delta];
}

class AddCarFuelTypeChanged extends AddCarEvent {
  const AddCarFuelTypeChanged(this.fuelType);

  final CarFuelType fuelType;

  @override
  List<Object?> get props => <Object?>[fuelType];
}

class AddCarFeatureToggled extends AddCarEvent {
  const AddCarFeatureToggled(this.featureId);

  final String featureId;

  @override
  List<Object?> get props => <Object?>[featureId];
}

/// [price] is the raw text from the field.
class AddCarPriceChanged extends AddCarEvent {
  const AddCarPriceChanged(this.price);

  final String price;

  @override
  List<Object?> get props => <Object?>[price];
}

class AddCarWeeklyDiscountChanged extends AddCarEvent {
  const AddCarWeeklyDiscountChanged(this.discount);

  final String discount;

  @override
  List<Object?> get props => <Object?>[discount];
}

class AddCarMonthlyDiscountChanged extends AddCarEvent {
  const AddCarMonthlyDiscountChanged(this.discount);

  final String discount;

  @override
  List<Object?> get props => <Object?>[discount];
}

class AddCarDepositRequiredChanged extends AddCarEvent {
  const AddCarDepositRequiredChanged({required this.value});

  final bool value;

  @override
  List<Object?> get props => <Object?>[value];
}

class AddCarDepositAmountChanged extends AddCarEvent {
  const AddCarDepositAmountChanged(this.amount);

  final String amount;

  @override
  List<Object?> get props => <Object?>[amount];
}

class AddCarRefundMethodChanged extends AddCarEvent {
  const AddCarRefundMethodChanged(this.methodId);

  final String methodId;

  @override
  List<Object?> get props => <Object?>[methodId];
}

class AddCarRefundTimelineChanged extends AddCarEvent {
  const AddCarRefundTimelineChanged(this.timelineId);

  final String timelineId;

  @override
  List<Object?> get props => <Object?>[timelineId];
}

class AddCarUnlimitedMileageChanged extends AddCarEvent {
  const AddCarUnlimitedMileageChanged({required this.value});

  final bool value;

  @override
  List<Object?> get props => <Object?>[value];
}

class AddCarMileageLimitChanged extends AddCarEvent {
  const AddCarMileageLimitChanged(this.limit);

  final String limit;

  @override
  List<Object?> get props => <Object?>[limit];
}

class AddCarChauffeurChanged extends AddCarEvent {
  const AddCarChauffeurChanged({required this.value});

  final bool value;

  @override
  List<Object?> get props => <Object?>[value];
}

class AddCarPickupOptionToggled extends AddCarEvent {
  const AddCarPickupOptionToggled(this.optionId);

  final String optionId;

  @override
  List<Object?> get props => <Object?>[optionId];
}

class AddCarDeliveryFeeTypeChanged extends AddCarEvent {
  const AddCarDeliveryFeeTypeChanged(this.feeTypeId);

  final String feeTypeId;

  @override
  List<Object?> get props => <Object?>[feeTypeId];
}

class AddCarLocationChanged extends AddCarEvent {
  const AddCarLocationChanged({
    required this.city,
    required this.country,
    required this.address,
  });

  final String city;
  final String country;
  final String address;

  @override
  List<Object?> get props => <Object?>[city, country, address];
}

class AddCarPlateNumberChanged extends AddCarEvent {
  const AddCarPlateNumberChanged(this.plateNumber);

  final String plateNumber;

  @override
  List<Object?> get props => <Object?>[plateNumber];
}

class AddCarChassisNumberChanged extends AddCarEvent {
  const AddCarChassisNumberChanged(this.chassisNumber);

  final String chassisNumber;

  @override
  List<Object?> get props => <Object?>[chassisNumber];
}

class AddCarRegistrationExpiryChanged extends AddCarEvent {
  const AddCarRegistrationExpiryChanged(this.date);

  final DateTime date;

  @override
  List<Object?> get props => <Object?>[date];
}

class AddCarInsuranceTypeChanged extends AddCarEvent {
  const AddCarInsuranceTypeChanged(this.typeId);

  final String typeId;

  @override
  List<Object?> get props => <Object?>[typeId];
}

class AddCarInsuranceCompanyChanged extends AddCarEvent {
  const AddCarInsuranceCompanyChanged(this.company);

  final String company;

  @override
  List<Object?> get props => <Object?>[company];
}

class AddCarInsuranceExpiryChanged extends AddCarEvent {
  const AddCarInsuranceExpiryChanged(this.date);

  final DateTime date;

  @override
  List<Object?> get props => <Object?>[date];
}

/// [path] null removes the file.
class AddCarDocumentChanged extends AddCarEvent {
  const AddCarDocumentChanged(this.slot, this.path);

  final CarDocumentSlot slot;
  final String? path;

  @override
  List<Object?> get props => <Object?>[slot, path];
}

class AddCarPhotosAdded extends AddCarEvent {
  const AddCarPhotosAdded(this.paths);

  final List<String> paths;

  @override
  List<Object?> get props => <Object?>[paths];
}

class AddCarPhotoRemoved extends AddCarEvent {
  const AddCarPhotoRemoved(this.photo);

  final ListingPhoto photo;

  @override
  List<Object?> get props => <Object?>[photo];
}

/// Next step when the current one is valid; submits after the last step.
class AddCarNextPressed extends AddCarEvent {
  const AddCarNextPressed();
}

/// Previous step; ignored on the first step (the screen closes instead).
class AddCarBackPressed extends AddCarEvent {
  const AddCarBackPressed();
}

/// "Submit Another": a blank form.
class AddCarStartedOver extends AddCarEvent {
  const AddCarStartedOver();
}
