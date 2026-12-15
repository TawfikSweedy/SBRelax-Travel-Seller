import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/usecases/car_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_state.dart';

class _MockGetListing extends Mock implements GetCarListingUseCase {}

class _MockSaveDecision extends Mock implements SaveCarDecisionUseCase {}

void main() {
  late _MockGetListing getListing;
  late _MockSaveDecision saveDecision;

  setUpAll(() => registerFallbackValue(CarListingStatus.submitted));

  const details = CarListingDetailsEntity(
    id: 'c-1',
    reference: 'SBC-1',
    title: 'Toyota Prado 2025',
    status: CarListingStatus.submitted,
    images: <String>[],
    vin: 'VIN',
    plate: 'RAD 412 C',
    transmission: 'AUTOMATIC',
    drive: '4WD',
    seats: 7,
    doors: 5,
    fuel: 'Diesel',
    agent: CarAgentContactEntity(
      company: 'Blue Nile Rentals',
      name: 'Eric',
      email: 'info@bluenile.rw',
      phone: '+250',
      location: 'Kigali',
    ),
    dailyPrice: 90,
    currency: 'USD',
    weeklyDiscountPercent: 10,
    monthlyDiscountPercent: 20,
    deposit: 300,
    mileage: 'UNLIMITED',
    insuranceType: 'COMPREHENSIVE',
    insuranceCompany: 'Radiant',
    documents: <CarDocumentEntity>[],
    description: '',
    features: <String>[],
    adminNotes: 'old',
  );

  const loaded = CarListingReviewState(
    status: CarReviewLoadStatus.loaded,
    details: details,
    selected: CarListingStatus.submitted,
    notes: 'old',
  );

  setUp(() {
    getListing = _MockGetListing();
    saveDecision = _MockSaveDecision();
  });

  CarListingReviewBloc build() =>
      CarListingReviewBloc(getListing: getListing, saveDecision: saveDecision);

  blocTest<CarListingReviewBloc, CarListingReviewState>(
    'loading preselects the current status and its notes',
    setUp: () => when(() => getListing('c-1')).thenAnswer(
      (_) async => const Success<CarListingDetailsEntity>(details),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadCarListingReview('c-1')),
    expect: () => const <CarListingReviewState>[
      CarListingReviewState(status: CarReviewLoadStatus.loading),
      loaded,
    ],
  );

  blocTest<CarListingReviewBloc, CarListingReviewState>(
    'a failed load keeps the error',
    setUp: () => when(() => getListing('c-1')).thenAnswer(
      (_) async => const Error<CarListingDetailsEntity>(
        ServerFailure(message: 'boom'),
      ),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadCarListingReview('c-1')),
    skip: 1,
    expect: () => const <CarListingReviewState>[
      CarListingReviewState(
        status: CarReviewLoadStatus.failure,
        errorMessage: 'boom',
      ),
    ],
  );

  blocTest<CarListingReviewBloc, CarListingReviewState>(
    'rejecting without a reason fails without calling the API',
    build: build,
    seed: () => loaded.copyWith(notes: '  '),
    act: (bloc) => bloc
      ..add(const CarStatusSelected(CarListingStatus.rejected))
      ..add(const CarDecisionSaved()),
    skip: 1,
    expect: () => <CarListingReviewState>[
      loaded.copyWith(
        notes: '  ',
        selected: CarListingStatus.rejected,
        saveStatus: CarDecisionSaveStatus.failure,
        reasonRequired: true,
      ),
    ],
    verify: (_) => verifyNever(
      () => saveDecision(
        id: any(named: 'id'),
        status: any(named: 'status'),
        notes: any(named: 'notes'),
      ),
    ),
  );

  blocTest<CarListingReviewBloc, CarListingReviewState>(
    'typing a reason clears the reason error',
    build: build,
    seed: () => loaded.copyWith(
      selected: CarListingStatus.rejected,
      reasonRequired: true,
      saveStatus: CarDecisionSaveStatus.failure,
    ),
    act: (bloc) => bloc.add(const CarNotesChanged('Blurry plate')),
    expect: () => <CarListingReviewState>[
      loaded.copyWith(
        selected: CarListingStatus.rejected,
        notes: 'Blurry plate',
      ),
    ],
  );

  blocTest<CarListingReviewBloc, CarListingReviewState>(
    'saving sends the status and trimmed notes',
    setUp: () => when(
      () => saveDecision(
        id: 'c-1',
        status: CarListingStatus.approved,
        notes: 'ok',
      ),
    ).thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded.copyWith(
      selected: CarListingStatus.approved,
      notes: ' ok ',
    ),
    act: (bloc) => bloc.add(const CarDecisionSaved()),
    expect: () => <CarListingReviewState>[
      loaded.copyWith(
        selected: CarListingStatus.approved,
        notes: ' ok ',
        saveStatus: CarDecisionSaveStatus.saving,
      ),
      loaded.copyWith(
        selected: CarListingStatus.approved,
        notes: ' ok ',
        saveStatus: CarDecisionSaveStatus.success,
      ),
    ],
  );

  blocTest<CarListingReviewBloc, CarListingReviewState>(
    'a failed save shows the server message',
    setUp: () => when(
      () => saveDecision(
        id: 'c-1',
        status: CarListingStatus.submitted,
        notes: 'old',
      ),
    ).thenAnswer(
      (_) async => const Error<void>(ServerFailure(message: 'nope')),
    ),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const CarDecisionSaved()),
    skip: 1,
    expect: () => <CarListingReviewState>[
      loaded.copyWith(
        saveStatus: CarDecisionSaveStatus.failure,
        errorMessage: () => 'nope',
      ),
    ],
  );
}
