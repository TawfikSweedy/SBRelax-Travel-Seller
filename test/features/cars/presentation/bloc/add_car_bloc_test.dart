import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_draft.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/submit_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

class MockSubmitCarUseCase extends Mock implements SubmitCarUseCase {}

final CarEntity _car = CarEntity(
  id: '7',
  name: 'Toyota Land Cruiser 2023',
  location: 'Muscat · Oman',
  referenceCode: 'SBC-7',
  status: CarStatus.approved,
  imagePath: 'https://cdn/cover.jpg',
  transmission: CarTransmission.automatic,
  seats: 7,
  fuelType: CarFuelType.petrol,
  pricePerDayUsd: 95,
  rating: 4.8,
  address: 'Airport Road',
  description: 'Big SUV',
  mileageLimitKm: 300,
  galleryImages: const <String>['https://cdn/a.jpg', 'https://cdn/b.jpg'],
  details: CarListingDetails(
    brandId: 'toyota',
    modelId: 'land_cruiser',
    year: 2023,
    categoryId: 'suv',
    doors: 5,
    driveSystem: CarDriveSystem.awd,
    largeBags: 4,
    smallBags: 2,
    featureIds: const <String>['gps'],
    depositRequired: true,
    depositAmountUsd: 300,
    refundMethodId: 'cash',
    refundTimelineId: 'on_return',
    withChauffeur: false,
    pickupOptionIds: const <String>['airport'],
    city: 'Muscat',
    country: 'Oman',
    documents: CarDocuments(
      plateNumber: 'MCT 1',
      chassisNumber: 'JTMHV05J904123456',
      registrationExpiry: DateTime(2027),
      registrationFront: 'https://cdn/front.jpg',
      registrationBack: 'https://cdn/back.jpg',
      insuranceTypeId: 'comprehensive',
      insuranceCompany: 'Oman Insurance',
      insuranceExpiry: DateTime(2027),
      insurancePolicy: 'https://cdn/policy.pdf',
    ),
  ),
);

void main() {
  late MockSubmitCarUseCase submit;

  setUpAll(
    () => registerFallbackValue(
      const CarDraft(
        name: '',
        description: '',
        transmission: CarTransmission.automatic,
        seats: 5,
        fuelType: CarFuelType.petrol,
        pricePerDayUsd: 1,
        mileageLimitKm: null,
        address: '',
        details: CarListingDetails(),
        photos: <ListingPhoto>[],
      ),
    ),
  );

  setUp(() => submit = MockSubmitCarUseCase());

  AddCarBloc addBloc() => AddCarBloc(submitCarUseCase: submit);

  /// Adds the events in order and waits until the bloc has handled them.
  Future<void> send(AddCarBloc bloc, List<AddCarEvent> events) async {
    events.forEach(bloc.add);
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }

  Future<void> next(AddCarBloc bloc) =>
      send(bloc, const <AddCarEvent>[AddCarNextPressed()]);

  Future<void> fillSpecs(AddCarBloc bloc) => send(bloc, const [
        AddCarBrandChanged('kia'),
        AddCarModelChanged('sportage'),
        AddCarYearChanged(2024),
        AddCarCategoryChanged('suv'),
        AddCarDescriptionChanged('Family SUV'),
        AddCarTransmissionChanged(CarTransmission.manual),
        AddCarDoorsChanged(5),
        AddCarSeatsChanged(5),
        AddCarDriveSystemChanged(CarDriveSystem.fwd),
        AddCarFuelTypeChanged(CarFuelType.diesel),
        AddCarPriceChanged('55'),
        AddCarDepositRequiredChanged(value: false),
        AddCarUnlimitedMileageChanged(value: true),
        AddCarChauffeurChanged(value: false),
        AddCarPickupOptionToggled(CarPickupIds.branch),
        AddCarLocationChanged(
          city: 'Kigali',
          country: 'Rwanda',
          address: 'KN 5 Rd',
        ),
      ]);

  Future<void> fillDocuments(AddCarBloc bloc) => send(bloc, [
        const AddCarPlateNumberChanged('RAD 1'),
        const AddCarChassisNumberChanged('knapu81bdm7123456'),
        AddCarRegistrationExpiryChanged(DateTime(2028)),
        const AddCarDocumentChanged(
          CarDocumentSlot.registrationFront,
          '/tmp/front.jpg',
        ),
        const AddCarDocumentChanged(
          CarDocumentSlot.registrationBack,
          '/tmp/back.jpg',
        ),
        const AddCarInsuranceTypeChanged('third_party'),
        const AddCarInsuranceCompanyChanged('Radiant'),
        AddCarInsuranceExpiryChanged(DateTime(2028)),
        const AddCarDocumentChanged(
          CarDocumentSlot.insurancePolicy,
          '/tmp/policy.pdf',
        ),
      ]);

  test('Partner Info has nothing to fill in', () async {
    final bloc = addBloc();
    await next(bloc);
    expect(bloc.state.step, AddCarStep.specs);
    expect(bloc.state.showErrors, isFalse);
  });

  test('Next on empty specs shows errors and stays', () async {
    final bloc = addBloc();
    await next(bloc);
    await next(bloc);
    expect(bloc.state.step, AddCarStep.specs);
    expect(bloc.state.showErrors, isTrue);
    expect(bloc.state.isIdentityInvalid, isTrue);
    expect(bloc.state.isPricingInvalid, isTrue);
  });

  test('changing the brand clears the model', () async {
    final bloc = addBloc();
    await send(bloc, const [
      AddCarBrandChanged('toyota'),
      AddCarModelChanged('camry'),
      AddCarYearChanged(2024),
    ]);
    expect(bloc.state.displayTitle, 'Toyota Camry 2024');

    await send(bloc, const [AddCarBrandChanged('kia')]);
    expect(bloc.state.modelId, isNull);
    expect(bloc.state.displayTitle, 'Kia 2024');
  });

  test('a required deposit needs an amount and refund terms', () async {
    final bloc = addBloc();
    await fillSpecs(bloc);
    expect(bloc.state.isStepValid(AddCarStep.specs), isTrue);

    await send(bloc, const [AddCarDepositRequiredChanged(value: true)]);
    expect(bloc.state.isDepositAmountInvalid, isTrue);
    expect(bloc.state.isStepValid(AddCarStep.specs), isFalse);

    await send(bloc, const [
      AddCarDepositAmountChanged('200'),
      AddCarRefundMethodChanged('cash'),
      AddCarRefundTimelineChanged('on_return'),
    ]);
    expect(bloc.state.isStepValid(AddCarStep.specs), isTrue);
  });

  test('limited mileage needs the km and delivery needs a fee type', () async {
    final bloc = addBloc();
    await fillSpecs(bloc);

    await send(bloc, const [AddCarUnlimitedMileageChanged(value: false)]);
    expect(bloc.state.isMileageLimitInvalid, isTrue);
    await send(bloc, const [AddCarMileageLimitChanged('250')]);
    expect(bloc.state.isMileageLimitInvalid, isFalse);

    await send(bloc, const [AddCarPickupOptionToggled(CarPickupIds.delivery)]);
    expect(bloc.state.isDeliveryFeeInvalid, isTrue);
    await send(bloc, const [AddCarDeliveryFeeTypeChanged('free')]);
    expect(bloc.state.isStepValid(AddCarStep.specs), isTrue);
  });

  test('discounts must be under 100%', () async {
    final bloc = addBloc();
    await fillSpecs(bloc);
    await send(bloc, const [AddCarWeeklyDiscountChanged('120')]);
    expect(bloc.state.isWeeklyDiscountInvalid, isTrue);
    await send(bloc, const [AddCarWeeklyDiscountChanged('')]);
    expect(bloc.state.isWeeklyDiscountInvalid, isFalse);
  });

  test('the chassis number must be a 17-character VIN', () async {
    final bloc = addBloc();
    await send(bloc, const [AddCarChassisNumberChanged('123')]);
    expect(bloc.state.isChassisInvalid, isTrue);
    await send(bloc, const [AddCarChassisNumberChanged('knapu81bdm7123456')]);
    expect(bloc.state.isChassisInvalid, isFalse);
  });

  test('bags stay between 0 and the maximum', () async {
    final bloc = addBloc();
    await send(bloc, const [AddCarLargeBagsChanged(-1)]);
    expect(bloc.state.largeBags, 0);
    await send(bloc, [
      for (var i = 0; i < 20; i++) const AddCarLargeBagsChanged(1),
    ]);
    expect(bloc.state.largeBags, AddCarState.maxBags);
  });

  test('a full new car is submitted as a create draft', () async {
    when(() => submit(any()))
        .thenAnswer((_) async => const Success<void>(null));
    final bloc = addBloc();
    await next(bloc);
    await fillSpecs(bloc);
    await next(bloc);
    await fillDocuments(bloc);
    await next(bloc);
    expect(bloc.state.step, AddCarStep.photos);

    await next(bloc);
    expect(bloc.state.showErrors, isTrue, reason: 'needs 5 photos');

    await send(bloc, const [
      AddCarPhotosAdded(<String>['/1', '/2', '/3', '/4', '/5', '/5']),
    ]);
    expect(bloc.state.photos, hasLength(5));
    await next(bloc);

    expect(bloc.state.submitStatus, AddCarSubmitStatus.success);
    final draft =
        verify(() => submit(captureAny())).captured.single as CarDraft;
    expect(draft.isEditing, isFalse);
    expect(draft.name, 'Kia Sportage 2024');
    expect(draft.mileageLimitKm, isNull);
    expect(draft.details.depositAmountUsd, isNull);
    expect(draft.details.documents.chassisNumber, 'KNAPU81BDM7123456');
    expect(draft.location, 'Kigali · Rwanda');
  });

  test('editing prefills every step and sends an update', () async {
    when(() => submit(any()))
        .thenAnswer((_) async => const Success<void>(null));
    final bloc = AddCarBloc(submitCarUseCase: submit, car: _car);
    final state = bloc.state;

    expect(state.isEditing, isTrue);
    expect(state.displayTitle, 'Toyota Land Cruiser 2023');
    expect(state.unlimitedMileage, isFalse);
    expect(state.mileageLimitKm, 300);
    expect(state.city, 'Muscat');
    expect(state.photos.first.source, ListingPhotoSource.network);
    for (final step in AddCarStep.values.take(3)) {
      expect(state.isStepValid(step), isTrue, reason: step.name);
    }

    await send(bloc, const [
      AddCarPhotosAdded(<String>['/c', '/d', '/e']),
    ]);
    for (var i = 0; i < AddCarStep.values.length; i++) {
      await next(bloc);
    }

    final draft =
        verify(() => submit(captureAny())).captured.single as CarDraft;
    expect(draft.carId, '7');
    expect(draft.pricePerDayUsd, 95);
    expect(draft.details.documents.insurancePolicy, 'https://cdn/policy.pdf');
  });

  test('a failed submit keeps the form and reports the error', () async {
    when(() => submit(any())).thenAnswer(
      (_) async => const Error<void>(ServerFailure(message: 'Nope')),
    );
    final bloc = AddCarBloc(submitCarUseCase: submit, car: _car);
    await send(bloc, const [
      AddCarPhotosAdded(<String>['/c', '/d', '/e']),
    ]);
    for (var i = 0; i < AddCarStep.values.length; i++) {
      await next(bloc);
    }
    expect(bloc.state.submitStatus, AddCarSubmitStatus.failure);
    expect(bloc.state.errorMessage, 'Nope');
    expect(bloc.state.step, AddCarStep.photos);
  });

  test('back steps back and stays on the first step', () async {
    final bloc = addBloc();
    await send(bloc, const [AddCarBackPressed()]);
    expect(bloc.state.step, AddCarStep.partnerInfo);
    await next(bloc);
    expect(bloc.state.step, AddCarStep.specs);
    await send(bloc, const [AddCarBackPressed()]);
    expect(bloc.state.step, AddCarStep.partnerInfo);
  });
}
