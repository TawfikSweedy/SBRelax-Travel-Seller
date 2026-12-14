import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/delete_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/get_cars_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/restore_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_state.dart';

class MockGetCarsUseCase extends Mock implements GetCarsUseCase {}

class MockRestoreCarUseCase extends Mock implements RestoreCarUseCase {}

class MockDeleteCarUseCase extends Mock implements DeleteCarUseCase {}

CarEntity _car({
  required String id,
  required String name,
  CarStatus status = CarStatus.approved,
  CarTransmission transmission = CarTransmission.automatic,
  CarFuelType fuelType = CarFuelType.petrol,
  String location = 'Muscat · Oman',
}) =>
    CarEntity(
      id: id,
      name: name,
      location: location,
      referenceCode: 'SBC-$id',
      status: status,
      imagePath: '',
      transmission: transmission,
      seats: 5,
      fuelType: fuelType,
      pricePerDayUsd: 50,
      rating: 4,
      address: '',
      description: '',
    );

void main() {
  late MockGetCarsUseCase getCars;
  late MockRestoreCarUseCase restoreCar;
  late MockDeleteCarUseCase deleteCar;

  final cruiser = _car(id: '1', name: 'Toyota Land Cruiser');
  final elantra = _car(
    id: '2',
    name: 'Hyundai Elantra',
    status: CarStatus.underReview,
    location: 'Amman · Jordan',
  );
  final sportage = _car(
    id: '3',
    name: 'Kia Sportage',
    status: CarStatus.archived,
    transmission: CarTransmission.manual,
    fuelType: CarFuelType.diesel,
  );
  final mercedes = _car(
    id: '4',
    name: 'Mercedes C200',
    status: CarStatus.submitted,
  );
  final cars = <CarEntity>[cruiser, elantra, sportage, mercedes];
  final loaded = CarsState(status: CarsStatus.loaded, cars: cars);

  CarsBloc buildBloc() => CarsBloc(
        getCarsUseCase: getCars,
        restoreCarUseCase: restoreCar,
        deleteCarUseCase: deleteCar,
      );

  setUp(() {
    getCars = MockGetCarsUseCase();
    restoreCar = MockRestoreCarUseCase();
    deleteCar = MockDeleteCarUseCase();
  });

  blocTest<CarsBloc, CarsState>(
    'LoadCars emits loading then loaded',
    setUp: () => when(() => getCars())
        .thenAnswer((_) async => Success<List<CarEntity>>(cars)),
    build: buildBloc,
    act: (bloc) => bloc.add(const LoadCars()),
    expect: () => <CarsState>[
      const CarsState(status: CarsStatus.loading),
      loaded,
    ],
  );

  blocTest<CarsBloc, CarsState>(
    'LoadCars emits failure when nothing is loaded yet',
    setUp: () => when(() => getCars()).thenAnswer(
      (_) async =>
          const Error<List<CarEntity>>(NetworkFailure(message: 'offline')),
    ),
    build: buildBloc,
    act: (bloc) => bloc.add(const LoadCars()),
    expect: () => <CarsState>[
      const CarsState(status: CarsStatus.loading),
      const CarsState(status: CarsStatus.failure, errorMessage: 'offline'),
    ],
  );

  blocTest<CarsBloc, CarsState>(
    'RefreshCars keeps existing data on failure',
    setUp: () => when(() => getCars()).thenAnswer(
      (_) async =>
          const Error<List<CarEntity>>(NetworkFailure(message: 'offline')),
    ),
    build: buildBloc,
    seed: () => loaded,
    act: (bloc) => bloc.add(const RefreshCars()),
    expect: () => <CarsState>[loaded.copyWith(actionError: 'offline')],
  );

  test('stats count pending as under review plus submitted', () {
    expect(loaded.countFor(null), 4);
    expect(loaded.countFor(CarStatus.approved), 1);
    expect(loaded.pendingCount, 2);
    expect(loaded.countFor(CarStatus.rejected), 0);
  });

  test('filteredCars combines search, status and attribute filters', () {
    expect(
      loaded.copyWith(searchQuery: 'amman').filteredCars,
      <CarEntity>[elantra],
    );
    expect(
      loaded.copyWith(searchQuery: 'sbc-4').filteredCars,
      <CarEntity>[mercedes],
    );
    expect(
      loaded.copyWith(statusFilter: () => CarStatus.submitted).filteredCars,
      <CarEntity>[mercedes],
    );
    expect(
      loaded
          .copyWith(transmissionFilter: () => CarTransmission.manual)
          .filteredCars,
      <CarEntity>[sportage],
    );
    expect(
      loaded
          .copyWith(
            fuelFilter: () => CarFuelType.petrol,
            statusFilter: () => CarStatus.approved,
          )
          .filteredCars,
      <CarEntity>[cruiser],
    );
  });

  blocTest<CarsBloc, CarsState>(
    'CarsAttributeFiltersChanged sets and clears the filters',
    build: buildBloc,
    seed: () => loaded,
    act: (bloc) => bloc
      ..add(
        const CarsAttributeFiltersChanged(
          transmission: CarTransmission.manual,
          fuelType: CarFuelType.diesel,
        ),
      )
      ..add(const CarsAttributeFiltersChanged()),
    expect: () => <CarsState>[
      loaded.copyWith(
        transmissionFilter: () => CarTransmission.manual,
        fuelFilter: () => CarFuelType.diesel,
      ),
      loaded,
    ],
  );

  blocTest<CarsBloc, CarsState>(
    'RestoreCarRequested re-reads the fleet and reports success',
    setUp: () {
      when(() => restoreCar('3'))
          .thenAnswer((_) async => const Success<void>(null));
      when(() => getCars()).thenAnswer(
        (_) async => Success<List<CarEntity>>(<CarEntity>[
          cruiser,
          elantra,
          sportage.copyWith(status: CarStatus.underReview),
          mercedes,
        ]),
      );
    },
    build: buildBloc,
    seed: () => loaded,
    act: (bloc) => bloc.add(const RestoreCarRequested('3')),
    expect: () => <CarsState>[
      loaded.copyWith(busyCarIds: <String>{'3'}),
      loaded.copyWith(
        cars: <CarEntity>[
          cruiser,
          elantra,
          sportage.copyWith(status: CarStatus.underReview),
          mercedes,
        ],
        busyCarIds: <String>{},
        feedback: CarsFeedback.carRestored,
      ),
    ],
  );

  blocTest<CarsBloc, CarsState>(
    'DeleteCarRequested removes the car',
    setUp: () => when(() => deleteCar('1'))
        .thenAnswer((_) async => const Success<void>(null)),
    build: buildBloc,
    seed: () => loaded,
    act: (bloc) => bloc.add(const DeleteCarRequested('1')),
    expect: () => <CarsState>[
      loaded.copyWith(busyCarIds: <String>{'1'}),
      loaded.copyWith(
        cars: <CarEntity>[elantra, sportage, mercedes],
        busyCarIds: <String>{},
        feedback: CarsFeedback.carDeleted,
      ),
    ],
  );

  blocTest<CarsBloc, CarsState>(
    'DeleteCarRequested keeps the car and reports the error on failure',
    setUp: () => when(() => deleteCar('1')).thenAnswer(
      (_) async => const Error<void>(ServerFailure(message: 'denied')),
    ),
    build: buildBloc,
    seed: () => loaded,
    act: (bloc) => bloc.add(const DeleteCarRequested('1')),
    expect: () => <CarsState>[
      loaded.copyWith(busyCarIds: <String>{'1'}),
      loaded.copyWith(busyCarIds: <String>{}, actionError: 'denied'),
    ],
  );
}
