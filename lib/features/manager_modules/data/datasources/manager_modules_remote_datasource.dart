import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/data/models/manager_module_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';

abstract class ManagerModulesRemoteDataSource {
  Future<List<ManagerModuleModel>> getModules();
}

class ManagerModulesRemoteDataSourceImpl
    implements ManagerModulesRemoteDataSource {
  const ManagerModulesRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  @override
  Future<List<ManagerModuleModel>> getModules() async {
    // TODO(backend): remove dummy data when the admin modules API is ready.
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    if (token == 'dummy_access_token') return _superAdminModules;

    final response = await dioClient.get(ApiEndpoints.managerModules);
    final data =
        response.data is Map<String, dynamic> ? response.data['data'] : null;
    if (data is! List) return const <ManagerModuleModel>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ManagerModuleModel.fromJson)
        .whereType<ManagerModuleModel>()
        .toList();
  }

  static const List<ManagerModuleModel> _superAdminModules =
      <ManagerModuleModel>[
    ManagerModuleModel(
      type: ManagerModuleType.flightBookings,
      access: ModuleAccess.writeReply,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.eVisas,
      access: ModuleAccess.writeReply,
      pendingCount: 10,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.businessSetup,
      access: ModuleAccess.writeReply,
      pendingCount: 82,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.hotelListings,
      access: ModuleAccess.writeReply,
      pendingCount: 2,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.carListings,
      access: ModuleAccess.writeReply,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.touristTrips,
      access: ModuleAccess.writeReply,
      pendingCount: 3,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.messages,
      access: ModuleAccess.writeReply,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.newsletter,
      access: ModuleAccess.writeReply,
    ),
    ManagerModuleModel(
      type: ManagerModuleType.rolesPermissions,
      access: ModuleAccess.read,
    ),
  ];
}
