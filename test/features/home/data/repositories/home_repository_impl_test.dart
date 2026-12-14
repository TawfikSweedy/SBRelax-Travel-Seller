import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/datasources/home_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/models/home_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/repositories/home_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';

class MockHomeRemoteDataSource extends Mock implements HomeRemoteDataSource {}

void main() {
  late MockHomeRemoteDataSource remoteDataSource;
  late HomeRepositoryImpl repository;

  const overview = HomeOverviewModel(
    firstName: 'Yousef',
    fullName: 'Yousef Hassan',
    email: 'design@test.com',
    phone: '+968 9999 9999',
    companyName: 'Hhunters Travel',
    memberSince: 'Oct 10, 2026',
    isActive: true,
    isVerifiedPartner: true,
    carRentalSummary: CarRentalSummaryModel(
      totalVehicles: 4,
      approvedVehicles: 3,
      rentalRequests: 6,
      needReview: 2,
      confirmedCompleted: 3,
      confirmedRequestValueUsd: 1240,
    ),
    stats: HomeStatsModel(
      totalVehicles: 4,
      approvedVehicles: 3,
      totalHotels: 3,
      approvedStays: 2,
      underReview: 1,
      customerViews: 27,
      guestReviews: 1,
      archived: 0,
    ),
    portfolioReadiness: PortfolioReadinessModel(
      percentage: 67,
      liveStays: 2,
      pending: 1,
      total: 3,
    ),
    recentListings: <RecentHotelListingModel>[],
  );

  setUp(() {
    remoteDataSource = MockHomeRemoteDataSource();
    repository = HomeRepositoryImpl(remoteDataSource: remoteDataSource);
  });

  group('HomeRepositoryImpl', () {
    test('getHomeOverview returns Success when remote data source succeeds',
        () async {
      when(() => remoteDataSource.getHomeOverview())
          .thenAnswer((_) async => overview);

      final result = await repository.getHomeOverview();

      expect(result, const Success<HomeOverviewEntity>(overview));
    });

    test('getHomeOverview returns Error(ServerFailure) on ServerException',
        () async {
      when(() => remoteDataSource.getHomeOverview()).thenThrow(
        const ServerException(message: 'Server down', statusCode: 500),
      );

      final result = await repository.getHomeOverview();

      expect(
        result,
        const Error<HomeOverviewEntity>(
          ServerFailure(message: 'Server down', code: '500'),
        ),
      );
    });
  });
}
