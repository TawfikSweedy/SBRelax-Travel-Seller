import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/submit_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

/// The Add / Edit Car wizard. Pass [car] to edit it.
class AddCarBloc extends Bloc<AddCarEvent, AddCarState> {
  AddCarBloc({required SubmitCarUseCase submitCarUseCase, CarEntity? car})
      : _submitCar = submitCarUseCase,
        super(car == null ? const AddCarState() : _fromCar(car)) {
    on<AddCarModelChanged>(
      (event, emit) => emit(state.copyWith(modelId: event.modelId)),
    );
    on<AddCarYearChanged>(
      (event, emit) => emit(state.copyWith(year: event.year)),
    );
    on<AddCarCategoryChanged>(
      (event, emit) => emit(state.copyWith(categoryId: event.categoryId)),
    );
    on<AddCarDescriptionChanged>(
      (event, emit) => emit(state.copyWith(description: event.description)),
    );
    on<AddCarTransmissionChanged>(
      (event, emit) => emit(state.copyWith(transmission: event.transmission)),
    );
    on<AddCarDoorsChanged>(
      (event, emit) => emit(state.copyWith(doors: event.doors)),
    );
    on<AddCarSeatsChanged>(
      (event, emit) => emit(state.copyWith(seats: event.seats)),
    );
    on<AddCarDriveSystemChanged>(
      (event, emit) => emit(state.copyWith(driveSystem: event.driveSystem)),
    );
    on<AddCarLargeBagsChanged>(
      (event, emit) =>
          emit(state.copyWith(largeBags: _bags(state.largeBags + event.delta))),
    );
    on<AddCarSmallBagsChanged>(
      (event, emit) =>
          emit(state.copyWith(smallBags: _bags(state.smallBags + event.delta))),
    );
    on<AddCarFuelTypeChanged>(
      (event, emit) => emit(state.copyWith(fuelType: event.fuelType)),
    );
    on<AddCarFeatureToggled>(
      (event, emit) => emit(
        state.copyWith(
          featureIds: _toggled(state.featureIds, event.featureId),
        ),
      ),
    );
    on<AddCarPriceChanged>(
      (event, emit) => emit(state.copyWith(price: _parseAmount(event.price))),
    );
    on<AddCarWeeklyDiscountChanged>(
      (event, emit) =>
          emit(state.copyWith(weeklyDiscount: _parseAmount(event.discount))),
    );
    on<AddCarMonthlyDiscountChanged>(
      (event, emit) =>
          emit(state.copyWith(monthlyDiscount: _parseAmount(event.discount))),
    );
    on<AddCarDepositRequiredChanged>(
      (event, emit) => emit(state.copyWith(depositRequired: event.value)),
    );
    on<AddCarDepositAmountChanged>(
      (event, emit) =>
          emit(state.copyWith(depositAmount: _parseAmount(event.amount))),
    );
    on<AddCarRefundMethodChanged>(
      (event, emit) => emit(state.copyWith(refundMethodId: event.methodId)),
    );
    on<AddCarRefundTimelineChanged>(
      (event, emit) => emit(state.copyWith(refundTimelineId: event.timelineId)),
    );
    on<AddCarUnlimitedMileageChanged>(
      (event, emit) => emit(state.copyWith(unlimitedMileage: event.value)),
    );
    on<AddCarMileageLimitChanged>(
      (event, emit) => emit(
        state.copyWith(mileageLimitKm: int.tryParse(event.limit.trim())),
      ),
    );
    on<AddCarChauffeurChanged>(
      (event, emit) => emit(state.copyWith(withChauffeur: event.value)),
    );
    on<AddCarPickupOptionToggled>(
      (event, emit) => emit(
        state.copyWith(
          pickupOptionIds: _toggled(state.pickupOptionIds, event.optionId),
        ),
      ),
    );
    on<AddCarDeliveryFeeTypeChanged>(
      (event, emit) => emit(state.copyWith(deliveryFeeTypeId: event.feeTypeId)),
    );
    on<AddCarLocationChanged>(
      (event, emit) => emit(
        state.copyWith(
          city: event.city,
          country: event.country,
          address: event.address,
        ),
      ),
    );
    on<AddCarPlateNumberChanged>(
      (event, emit) => emit(state.copyWith(plateNumber: event.plateNumber)),
    );
    on<AddCarChassisNumberChanged>(
      (event, emit) => emit(state.copyWith(chassisNumber: event.chassisNumber)),
    );
    on<AddCarRegistrationExpiryChanged>(
      (event, emit) => emit(state.copyWith(registrationExpiry: event.date)),
    );
    on<AddCarInsuranceTypeChanged>(
      (event, emit) => emit(state.copyWith(insuranceTypeId: event.typeId)),
    );
    on<AddCarInsuranceCompanyChanged>(
      (event, emit) => emit(state.copyWith(insuranceCompany: event.company)),
    );
    on<AddCarInsuranceExpiryChanged>(
      (event, emit) => emit(state.copyWith(insuranceExpiry: event.date)),
    );
    on<AddCarPhotoRemoved>(
      (event, emit) => emit(
        state.copyWith(
          photos: state.photos.where((p) => p != event.photo).toList(),
        ),
      ),
    );
    on<AddCarBrandChanged>(_onBrandChanged);
    on<AddCarDocumentChanged>(_onDocumentChanged);
    on<AddCarPhotosAdded>(_onPhotosAdded);
    on<AddCarNextPressed>(_onNext, transformer: droppable());
    on<AddCarBackPressed>(_onBack);
    on<AddCarStartedOver>(
      (event, emit) => emit(AddCarState(formVersion: state.formVersion + 1)),
    );
  }

  final SubmitCarUseCase _submitCar;

  static AddCarState _fromCar(CarEntity car) {
    final d = car.details ?? const CarListingDetails();
    final docs = d.documents;
    final parts = car.location.split('·').map((p) => p.trim()).toList();
    final photoPaths =
        car.galleryImages.isNotEmpty ? car.galleryImages : [car.imagePath];
    // Seats outside the offered range would be invisible in the chips.
    final seats = CarCatalog.seatOptions.contains(car.seats) ? car.seats : null;

    return AddCarState(
      carId: car.id,
      brandId: CarCatalog.brand(d.brandId)?.id,
      modelId: CarCatalog.model(d.brandId, d.modelId)?.id,
      year: d.year,
      categoryId: d.categoryId,
      description: car.description,
      transmission: car.transmission,
      doors: d.doors,
      seats: seats,
      driveSystem: d.driveSystem,
      largeBags: d.largeBags,
      smallBags: d.smallBags,
      fuelType: car.fuelType,
      featureIds: d.featureIds.toSet(),
      price: car.pricePerDayUsd,
      weeklyDiscount: d.weeklyDiscountPercent,
      monthlyDiscount: d.monthlyDiscountPercent,
      depositRequired: d.depositRequired,
      depositAmount: d.depositAmountUsd,
      refundMethodId: d.refundMethodId,
      refundTimelineId: d.refundTimelineId,
      unlimitedMileage: car.mileageLimitKm == null,
      mileageLimitKm: car.mileageLimitKm,
      withChauffeur: d.withChauffeur,
      pickupOptionIds: d.pickupOptionIds.toSet(),
      deliveryFeeTypeId: d.deliveryFeeTypeId,
      city: d.city.isNotEmpty ? d.city : parts.first,
      country: d.country.isNotEmpty
          ? d.country
          : (parts.length > 1 ? parts.last : ''),
      address: car.address,
      plateNumber: docs.plateNumber,
      chassisNumber: docs.chassisNumber,
      registrationExpiry: docs.registrationExpiry,
      registrationFront: docs.registrationFront,
      registrationBack: docs.registrationBack,
      insuranceTypeId: docs.insuranceTypeId,
      insuranceCompany: docs.insuranceCompany,
      insuranceExpiry: docs.insuranceExpiry,
      insurancePolicy: docs.insurancePolicy,
      photos: <ListingPhoto>[
        for (final path in photoPaths.where((p) => p.isNotEmpty))
          ListingPhoto.fromPath(path),
      ],
    );
  }

  void _onBrandChanged(AddCarBrandChanged event, Emitter<AddCarState> emit) {
    if (event.brandId == state.brandId) return;
    // Models belong to a brand.
    emit(state.copyWith(brandId: event.brandId, modelId: null));
  }

  void _onDocumentChanged(
    AddCarDocumentChanged event,
    Emitter<AddCarState> emit,
  ) {
    final path = event.path;
    emit(
      switch (event.slot) {
        CarDocumentSlot.registrationFront =>
          state.copyWith(registrationFront: path),
        CarDocumentSlot.registrationBack =>
          state.copyWith(registrationBack: path),
        CarDocumentSlot.insurancePolicy =>
          state.copyWith(insurancePolicy: path),
      },
    );
  }

  void _onPhotosAdded(AddCarPhotosAdded event, Emitter<AddCarState> emit) {
    final known = state.photos.map((p) => p.path).toSet();
    final added = <ListingPhoto>[
      for (final path in event.paths)
        if (known.add(path))
          ListingPhoto(path: path, source: ListingPhotoSource.file),
    ];
    emit(state.copyWith(photos: <ListingPhoto>[...state.photos, ...added]));
  }

  Future<void> _onNext(
    AddCarNextPressed event,
    Emitter<AddCarState> emit,
  ) async {
    if (state.isSubmitting) return;
    if (!state.isStepValid(state.step)) {
      emit(state.copyWith(showErrors: true));
      return;
    }
    if (state.isLastStep) {
      await _submit(emit);
      return;
    }
    emit(
      state.copyWith(
        step: AddCarStep.values[state.step.index + 1],
        showErrors: false,
      ),
    );
  }

  void _onBack(AddCarBackPressed event, Emitter<AddCarState> emit) {
    if (state.step.index == 0 || state.isSubmitting) return;
    emit(
      state.copyWith(
        step: AddCarStep.values[state.step.index - 1],
        showErrors: false,
      ),
    );
  }

  Future<void> _submit(Emitter<AddCarState> emit) async {
    emit(state.copyWith(submitStatus: AddCarSubmitStatus.submitting));
    final result = await _submitCar(state.toDraft());
    switch (result) {
      case Success<void>():
        emit(state.copyWith(submitStatus: AddCarSubmitStatus.success));
      case Error<void>(:final failure):
        emit(
          state.copyWith(
            submitStatus: AddCarSubmitStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  static Set<String> _toggled(Set<String> ids, String id) {
    final next = {...ids};
    if (!next.remove(id)) next.add(id);
    return next;
  }

  static int _bags(int value) => value.clamp(0, AddCarState.maxBags);

  static num? _parseAmount(String value) =>
      num.tryParse(value.trim().replaceAll(',', '.'));
}
