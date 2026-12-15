import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/data/models/manager_home_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';

abstract class ManagerHomeRemoteDataSource {
  Future<ManagerHomeOverviewModel> getOverview();
}

class ManagerHomeRemoteDataSourceImpl implements ManagerHomeRemoteDataSource {
  const ManagerHomeRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  @override
  Future<ManagerHomeOverviewModel> getOverview() async {
    // TODO(backend): remove dummy data when the admin overview API is ready.
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    if (token == 'dummy_access_token') {
      return _dummyOverview;
    }

    final response = await dioClient.get(ApiEndpoints.managerHomeOverview);
    final data =
        response.data is Map<String, dynamic> ? response.data['data'] : null;
    return ManagerHomeOverviewModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  static const ManagerHomeOverviewModel _dummyOverview =
      ManagerHomeOverviewModel(
    adminName: 'Sara Khalil',
    pendingEVisas: 10,
    pendingCompanySetups: 82,
    todayProfitUsd: 420,
    monthProfitUsd: 8640,
    totalSalesUsd: 294096.81,
    flightApiLabel: 'Duffel Sandbox',
    isFlightApiActive: true,
    recentFlightBookings: <FlightBookingSummaryModel>[
      FlightBookingSummaryModel(
        reference: 'SBT7QK',
        passengerName: 'Ali Nasser',
        flightNumber: 'ZZ 4029',
        origin: 'AUH',
        destination: 'CAI',
        amountUsd: 137.63,
        status: FlightBookingStatus.confirmed,
      ),
      FlightBookingSummaryModel(
        reference: 'SBT2LM',
        passengerName: 'Grace Uwase',
        flightNumber: 'ZZ 3551',
        origin: 'KGL',
        destination: 'MCT',
        amountUsd: 209.10,
        status: FlightBookingStatus.pending,
      ),
      FlightBookingSummaryModel(
        reference: 'SBT9XA',
        passengerName: 'Hassan Omar',
        flightNumber: 'SV 0312',
        origin: 'CAI',
        destination: 'AUH',
        amountUsd: 242.34,
        status: FlightBookingStatus.expired,
      ),
    ],
  );
}
