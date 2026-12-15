import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/data/datasources/roles_permissions_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late RolesPermissionsRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = RolesPermissionsRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test("the team and Omar's permissions match the design", () async {
    final team = await dataSource.getAdminTeam();
    expect(team.map((a) => a.fullName), <String>['Sara Khalil', 'Omar Haddad']);
    final p = await dataSource.getAdminPermissions('adm-2');
    expect(p.viewerAccess, AccessLevel.read);
    expect(p.countries, hasLength(8));
    expect(p.allowedCountryCodes, <String>{'OM'});
    expect(p.modules, hasLength(9));
    expect(
      p.modules.where((m) => m.level == AccessLevel.write).map((m) => m.key),
      <String>['e_visas', 'messages'],
    );
  });

  test('a saved update shows on the next read', () async {
    await dataSource.updateAdminPermissions(
      'adm-2',
      const AdminPermissionsUpdate(
        jobTitle: 'Operations Manager',
        allowedCountryCodes: <String>{'EG', 'OM'},
        moduleLevels: <String, AccessLevel>{'audit_logs': AccessLevel.read},
      ),
    );
    final p = await dataSource.getAdminPermissions('adm-2');
    expect(p.jobTitle, 'Operations Manager');
    expect(p.allowedCountryCodes, <String>{'EG', 'OM'});
    expect(
      p.modules.firstWhere((m) => m.key == 'audit_logs').level,
      AccessLevel.read,
    );
    expect(
      p.modules.firstWhere((m) => m.key == 'e_visas').level,
      AccessLevel.none,
    );
  });

  test('an unknown admin is an error', () {
    expect(
      () => dataSource.getAdminPermissions('nope'),
      throwsA(isA<ServerException>()),
    );
  });
}
