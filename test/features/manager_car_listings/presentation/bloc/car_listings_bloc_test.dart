import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/usecases/car_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_state.dart';

class _MockGetListings extends Mock implements GetCarListingsUseCase {}

CarListingEntity _car(
  String id,
  String title,
  String company,
  CarListingStatus status,
) =>
    CarListingEntity(
      id: id,
      reference: 'SBC-${id.toUpperCase()}',
      title: title,
      imageUrl: '',
      agentCompany: company,
      agentEmail: '${company.toLowerCase()}@mail.com',
      city: 'Kigali',
      country: 'Rwanda',
      dailyPrice: 90,
      currency: 'USD',
      submittedAt: DateTime(2026, 12, 9),
      status: status,
    );

void main() {
  late _MockGetListings getListings;

  final prado =
      _car('c-1', 'Toyota Prado', 'BlueNile', CarListingStatus.submitted);
  final elantra =
      _car('c-2', 'Hyundai Elantra', 'Hhunters', CarListingStatus.underReview);
  final eClass =
      _car('c-3', 'Mercedes E-Class', 'Kilima', CarListingStatus.approved);
  final all = <CarListingEntity>[prado, elantra, eClass];

  setUp(() => getListings = _MockGetListings());

  CarListingsBloc build() => CarListingsBloc(getListings: getListings);

  blocTest<CarListingsBloc, CarListingsState>(
    'loads the listings',
    setUp: () => when(() => getListings())
        .thenAnswer((_) async => Success<List<CarListingEntity>>(all)),
    build: build,
    act: (bloc) => bloc.add(const LoadCarListings()),
    expect: () => <CarListingsState>[
      const CarListingsState(status: CarListingsLoadStatus.loading),
      CarListingsState(status: CarListingsLoadStatus.loaded, listings: all),
    ],
  );

  blocTest<CarListingsBloc, CarListingsState>(
    'a failed refresh keeps the current list',
    setUp: () => when(() => getListings()).thenAnswer(
      (_) async =>
          const Error<List<CarListingEntity>>(ServerFailure(message: 'boom')),
    ),
    build: build,
    seed: () =>
        CarListingsState(status: CarListingsLoadStatus.loaded, listings: all),
    act: (bloc) => bloc.add(const RefreshCarListings()),
    expect: () => <CarListingsState>[
      CarListingsState(
        status: CarListingsLoadStatus.failure,
        listings: all,
        errorMessage: 'boom',
      ),
    ],
  );

  group('visibleListings', () {
    final state =
        CarListingsState(status: CarListingsLoadStatus.loaded, listings: all);

    test('shows everything by default', () {
      expect(state.visibleListings, all);
    });

    test('filters by status', () {
      expect(
        state
            .copyWith(filter: () => CarListingStatus.underReview)
            .visibleListings,
        <CarListingEntity>[elantra],
      );
    });

    test('searches reference, car and agent, ignoring case', () {
      expect(state.copyWith(query: 'sbc-c-3').visibleListings, [eClass]);
      expect(state.copyWith(query: 'prado').visibleListings, [prado]);
      expect(state.copyWith(query: 'HHUNTERS').visibleListings, [elantra]);
      expect(state.copyWith(query: 'kilima@').visibleListings, [eClass]);
    });

    test('combines the search with the status chip', () {
      expect(
        state
            .copyWith(query: 'prado', filter: () => CarListingStatus.approved)
            .visibleListings,
        isEmpty,
      );
    });
  });

  blocTest<CarListingsBloc, CarListingsState>(
    'search and chip events update the state',
    build: build,
    act: (bloc) => bloc
      ..add(const CarListingsSearchChanged('kia'))
      ..add(const CarListingsFilterChanged(CarListingStatus.archived))
      ..add(const CarListingsFilterChanged(null)),
    expect: () => const <CarListingsState>[
      CarListingsState(query: 'kia'),
      CarListingsState(query: 'kia', filter: CarListingStatus.archived),
      CarListingsState(query: 'kia'),
    ],
  );
}
