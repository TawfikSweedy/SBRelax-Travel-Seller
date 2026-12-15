import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/data/models/admin_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

abstract class RolesPermissionsRemoteDataSource {
  Future<List<AdminAccountEntity>> getAdminTeam();

  Future<AdminPermissionsEntity> getAdminPermissions(String adminId);

  Future<void> updateAdminPermissions(
    String adminId,
    AdminPermissionsUpdate update,
  );
}

class RolesPermissionsRemoteDataSourceImpl
    implements RolesPermissionsRemoteDataSource {
  RolesPermissionsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the admin team APIs are ready.
  static final _DummyAdminTeam _dummy = _DummyAdminTeam();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  dynamic _data(dynamic body) =>
      body is Map<String, dynamic> ? body['data'] : null;

  @override
  Future<List<AdminAccountEntity>> getAdminTeam() async {
    if (await _isDummy()) return _dummy.team();
    final response = await dioClient.get(ApiEndpoints.managerAdminTeam);
    return adminTeamFromJson(_data(response.data));
  }

  @override
  Future<AdminPermissionsEntity> getAdminPermissions(String adminId) async {
    if (await _isDummy()) return _dummy.permissions(adminId);
    final response =
        await dioClient.get(ApiEndpoints.managerAdminPermissions(adminId));
    final data = _data(response.data);
    return AdminPermissionsModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  @override
  Future<void> updateAdminPermissions(
    String adminId,
    AdminPermissionsUpdate update,
  ) async {
    if (await _isDummy()) return _dummy.update(adminId, update);
    await dioClient.put(
      ApiEndpoints.managerAdminPermissions(adminId),
      data: adminPermissionsUpdateToJson(update),
    );
  }
}

/// In-memory team: saved permissions last until the app restarts.
class _DummyAdminTeam {
  _DummyAdminTeam();

  final List<AdminAccountEntity> _team = <AdminAccountEntity>[
    AdminAccountModel(
      id: 'adm-1',
      fullName: 'Sara Khalil',
      jobTitle: 'General Manager',
      email: 'manager@sbrelaxtravel.com',
      role: AdminRole.superAdmin,
      isActive: true,
      isCurrentUser: true,
      lastLoginAt: DateTime(2026, 12, 9),
      createdAt: DateTime(2026, 7, 20),
    ),
    AdminAccountModel(
      id: 'adm-2',
      fullName: 'Omar Haddad',
      jobTitle: 'Visa Specialist',
      email: 'omar.h@sbrelaxtravel.com',
      role: AdminRole.admin,
      isActive: true,
      isCurrentUser: false,
      lastLoginAt: DateTime(2026, 9, 19),
      createdAt: DateTime(2026, 9, 19),
    ),
  ];

  static const List<AllowedCountryEntity> _countries = <AllowedCountryEntity>[
    AllowedCountryEntity(code: 'BI', name: 'Burundi'),
    AllowedCountryEntity(code: 'EG', name: 'Egypt'),
    AllowedCountryEntity(code: 'OM', name: 'Oman'),
    AllowedCountryEntity(code: 'RW', name: 'Rwanda'),
    AllowedCountryEntity(code: 'TZ', name: 'Tanzania'),
    AllowedCountryEntity(code: 'UG', name: 'Uganda'),
    AllowedCountryEntity(code: 'US', name: 'United States'),
    AllowedCountryEntity(code: 'SA', name: 'السعودية'),
  ];

  static const List<String> _presets = <String>[
    'Flight Specialist',
    'Visa Specialist',
    'Business Setup Consultant',
    'Customer Support Officer',
    'Operations Manager',
    'General Manager',
  ];

  static const List<(String, String)> _moduleNames = <(String, String)>[
    ('dashboard_analytics', 'Dashboard Analytics'),
    ('flight_bookings', 'Flight Bookings'),
    ('e_visas', 'E-Visas'),
    ('business_setup', 'Business Setup'),
    ('hotel_listings', 'Hotel Listings'),
    ('car_listings', 'Car Listings'),
    ('messages', 'Messages'),
    ('audit_logs', 'Audit Logs'),
    ('roles_permissions', 'Roles & Permissions'),
  ];

  final Map<String, Set<String>> _allowed = <String, Set<String>>{
    'adm-2': <String>{'OM'},
  };

  final Map<String, Map<String, AccessLevel>> _levels =
      <String, Map<String, AccessLevel>>{
    'adm-2': <String, AccessLevel>{
      'dashboard_analytics': AccessLevel.read,
      'flight_bookings': AccessLevel.read,
      'e_visas': AccessLevel.write,
      'messages': AccessLevel.write,
    },
  };

  List<AdminAccountEntity> team() => List<AdminAccountEntity>.of(_team);

  AdminAccountEntity _admin(String id) => _team.firstWhere(
        (a) => a.id == id,
        orElse: () => throw const ServerException(message: 'Admin not found.'),
      );

  AdminPermissionsEntity permissions(String id) {
    final admin = _admin(id);
    final levels = _levels[id] ?? const <String, AccessLevel>{};
    return AdminPermissionsModel(
      admin: admin,
      // The design shows the read-only variant of this page.
      viewerAccess: AccessLevel.read,
      jobTitle: admin.jobTitle,
      jobTitlePresets: _presets,
      countries: _countries,
      allowedCountryCodes: Set<String>.of(_allowed[id] ?? const <String>{}),
      modules: <ModulePermissionEntity>[
        for (final (key, name) in _moduleNames)
          ModulePermissionEntity(
            key: key,
            name: name,
            level: levels[key] ?? AccessLevel.none,
          ),
      ],
    );
  }

  void update(String id, AdminPermissionsUpdate update) {
    final index = _team.indexWhere((a) => a.id == id);
    if (index < 0) throw const ServerException(message: 'Admin not found.');
    _team[index] = _team[index].copyWith(jobTitle: update.jobTitle);
    _allowed[id] = Set<String>.of(update.allowedCountryCodes);
    _levels[id] = Map<String, AccessLevel>.of(update.moduleLevels);
  }
}
