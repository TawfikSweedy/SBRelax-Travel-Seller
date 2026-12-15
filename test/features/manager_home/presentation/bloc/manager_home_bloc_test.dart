import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/usecases/get_manager_home_overview_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_state.dart';

class _MockGetOverview extends Mock implements GetManagerHomeOverviewUseCase {}

void main() {
  late _MockGetOverview getOverview;

  const overview = ManagerHomeOverviewEntity(
    adminName: 'SB Manager',
    pendingEVisas: 10,
    pendingCompanySetups: 82,
    todayProfitUsd: 420,
    monthProfitUsd: 8640,
    totalSalesUsd: 294096.81,
    flightApiLabel: 'Duffel Sandbox',
    isFlightApiActive: true,
    recentFlightBookings: <FlightBookingSummaryEntity>[],
  );

  setUp(() => getOverview = _MockGetOverview());

  ManagerHomeBloc build() => ManagerHomeBloc(getOverview: getOverview);

  test('total pending adds e-visas and company setups', () {
    expect(overview.totalPending, 92);
  });

  blocTest<ManagerHomeBloc, ManagerHomeState>(
    'load emits loading then loaded',
    setUp: () => when(() => getOverview())
        .thenAnswer((_) async => const Success(overview)),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerHome()),
    expect: () => const <ManagerHomeState>[
      ManagerHomeLoading(),
      ManagerHomeLoaded(overview: overview),
    ],
  );

  blocTest<ManagerHomeBloc, ManagerHomeState>(
    'load emits an error on failure',
    setUp: () => when(() => getOverview()).thenAnswer(
      (_) async => const Error(ServerFailure(message: 'boom')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerHome()),
    expect: () => const <ManagerHomeState>[
      ManagerHomeLoading(),
      ManagerHomeError(message: 'boom'),
    ],
  );

  blocTest<ManagerHomeBloc, ManagerHomeState>(
    'refresh keeps the data on screen instead of showing the loader',
    setUp: () => when(() => getOverview())
        .thenAnswer((_) async => const Success(overview)),
    build: build,
    seed: () => const ManagerHomeLoaded(overview: overview),
    act: (bloc) => bloc.add(const RefreshManagerHome()),
    expect: () => const <ManagerHomeState>[],
    verify: (_) => verify(() => getOverview()).called(1),
  );
}
