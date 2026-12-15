import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/data/models/target_country_model.dart';

abstract class TargetCountryRemoteDataSource {
  Future<List<TargetCountryModel>> getCountries();
}

class TargetCountryRemoteDataSourceImpl
    implements TargetCountryRemoteDataSource {
  const TargetCountryRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  @override
  Future<List<TargetCountryModel>> getCountries() async {
    // TODO(backend): remove the dummy list when the countries API is ready.
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    if (token == 'dummy_access_token') return _dummy;

    final response = await dioClient.get(ApiEndpoints.managerCountries);
    final body = response.data;
    return targetCountriesFromJson(
      body is Map<String, dynamic> ? body['data'] : null,
    );
  }

  static const List<TargetCountryModel> _dummy = <TargetCountryModel>[
    TargetCountryModel(code: 'BI', name: 'Burundi'),
    TargetCountryModel(code: 'EG', name: 'Egypt'),
    TargetCountryModel(code: 'OM', name: 'Oman'),
    TargetCountryModel(code: 'RW', name: 'Rwanda'),
    TargetCountryModel(code: 'TZ', name: 'Tanzania'),
    TargetCountryModel(code: 'UG', name: 'Uganda'),
    TargetCountryModel(code: 'US', name: 'United States'),
    TargetCountryModel(code: 'SA', name: 'السعودية'),
  ];
}
