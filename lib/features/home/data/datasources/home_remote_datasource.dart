import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/models/home_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';

abstract class HomeRemoteDataSource {
  Future<HomeOverviewModel> getHomeOverview();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  @override
  Future<HomeOverviewModel> getHomeOverview() async {
    // TODO(backend): remove dummy data when real home overview API is ready.
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    if (token == 'dummy_access_token') {
      return _dummyOverview();
    }

    final response = await dioClient.get(ApiEndpoints.homeOverview);
    final data =
        response.data is Map<String, dynamic> ? response.data['data'] : null;
    return HomeOverviewModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  HomeOverviewModel _dummyOverview() {
    return const HomeOverviewModel(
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
      recentListings: <RecentHotelListingModel>[
        RecentHotelListingModel(
          id: '1',
          name: 'Intercontinental Amman',
          location: 'Amman · Jordan',
          referenceCode: 'SBH-4130941B0A56BF8B',
          status: ListingStatus.approved,
          imagePath: AssetPaths.hotelSample1,
          isLocalAsset: true,
          viewsCount: 15,
          messagesCount: 3,
          rating: 4.8,
          priceUsd: 120,
        ),
        RecentHotelListingModel(
          id: '2',
          name: 'Soneva Jani Resort',
          location: 'Muscat · Oman',
          referenceCode: 'SBH-E0A9AA9970511CD8',
          status: ListingStatus.underReview,
          imagePath: AssetPaths.hotelSample2,
          isLocalAsset: true,
          viewsCount: 8,
          messagesCount: 0,
          rating: 0,
          priceUsd: 320,
        ),
        RecentHotelListingModel(
          id: '3',
          name: 'Elsafa Hotel',
          location: 'Khartoum · Sudan',
          referenceCode: 'SBH-D35BC1D3DCF6A84E',
          status: ListingStatus.rejected,
          imagePath: AssetPaths.hotelSample3,
          isLocalAsset: true,
          viewsCount: 12,
          messagesCount: 1,
          rating: 4.2,
          priceUsd: 95,
          adminNote: 'Please upload at least 5 clear photos of the rooms.',
        ),
      ],
    );
  }
}
