import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/usecases/get_home_overview_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_event.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_state.dart';

class MockGetHomeOverviewUseCase extends Mock
    implements GetHomeOverviewUseCase {}

void main() {
  late MockGetHomeOverviewUseCase getHomeOverviewUseCase;

  const overview = HomeOverviewEntity(
    firstName: 'Yousef',
    fullName: 'Yousef Hassan',
    email: 'design@test.com',
    phone: '+968 9999 9999',
    companyName: 'Hhunters Travel',
    memberSince: 'Oct 10, 2026',
    isActive: true,
    isVerifiedPartner: true,
    carRentalSummary: CarRentalSummaryEntity(
      totalVehicles: 4,
      approvedVehicles: 3,
      rentalRequests: 6,
      needReview: 2,
      confirmedCompleted: 3,
      confirmedRequestValueUsd: 1240,
    ),
    stats: HomeStatsEntity(
      totalVehicles: 4,
      approvedVehicles: 3,
      totalHotels: 3,
      approvedStays: 2,
      underReview: 1,
      customerViews: 27,
      guestReviews: 1,
      archived: 0,
    ),
    portfolioReadiness: PortfolioReadinessEntity(
      percentage: 67,
      liveStays: 2,
      pending: 1,
      total: 3,
    ),
    recentListings: <RecentHotelListingEntity>[],
  );

  setUp(() {
    getHomeOverviewUseCase = MockGetHomeOverviewUseCase();
  });

  group('HomeBloc', () {
    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeLoaded] when LoadHomeOverview succeeds',
      build: () {
        when(() => getHomeOverviewUseCase()).thenAnswer(
          (_) async => const Success<HomeOverviewEntity>(overview),
        );
        return HomeBloc(getHomeOverviewUseCase: getHomeOverviewUseCase);
      },
      act: (bloc) => bloc.add(const LoadHomeOverview()),
      expect: () => const <HomeState>[
        HomeLoading(),
        HomeLoaded(overview: overview),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeError] when LoadHomeOverview fails',
      build: () {
        when(() => getHomeOverviewUseCase()).thenAnswer(
          (_) async => const Error<HomeOverviewEntity>(
            ServerFailure(message: 'Failed to load'),
          ),
        );
        return HomeBloc(getHomeOverviewUseCase: getHomeOverviewUseCase);
      },
      act: (bloc) => bloc.add(const LoadHomeOverview()),
      expect: () => const <HomeState>[
        HomeLoading(),
        HomeError(message: 'Failed to load'),
      ],
    );
  });
}
