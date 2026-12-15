import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/data/models/admin_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

void main() {
  test('team accepts a wrapped list and reads role spellings', () {
    final team = adminTeamFromJson(<String, dynamic>{
      'admins': <dynamic>[
        <String, dynamic>{
          'id': 1,
          'name': 'Sara Khalil',
          'role': 'super_admin',
          'is_me': true,
          'created_at': '2026-07-20T00:00:00Z',
        },
        <String, dynamic>{
          'id': 2,
          'full_name': 'Omar Haddad',
          'role': 'Admin',
          'status': 'inactive',
        },
      ],
    });
    expect(team.map((a) => a.role), <AdminRole>[
      AdminRole.superAdmin,
      AdminRole.admin,
    ]);
    expect(team.first.isCurrentUser, isTrue);
    expect(team.first.isActive, isTrue);
    expect(team.first.createdAt, isNotNull);
    expect(team.first.initials, 'SK');
    expect(team.last.isActive, isFalse);
    expect(team.last.canAssignPermissions, isTrue);
    expect(team.first.canAssignPermissions, isFalse);
  });

  test('access levels fall back to no access', () {
    expect(accessLevelFromJson('write_reply'), AccessLevel.write);
    expect(accessLevelFromJson('READ'), AccessLevel.read);
    expect(accessLevelFromJson('admin'), AccessLevel.none);
    expect(accessLevelFromJson(null), AccessLevel.none);
  });

  test('permissions parse and the update serialises back', () {
    final p = AdminPermissionsModel.fromJson(const <String, dynamic>{
      'admin': <String, dynamic>{'id': 'a', 'job_title': 'Visa Specialist'},
      'viewer_access': 'write',
      'job_title_presets': <dynamic>['Flight Specialist', ''],
      'countries': <dynamic>[
        <String, dynamic>{'code': 'om', 'name': 'Oman'},
        <String, dynamic>{'name': 'No code'},
      ],
      'allowed_countries': <dynamic>['om'],
      'modules': <dynamic>[
        <String, dynamic>{
          'key': 'e_visas',
          'name': 'E-Visas',
          'level': 'write',
        },
        <String, dynamic>{'name': 'No key'},
      ],
    });
    expect(p.canEdit, isTrue);
    expect(p.jobTitle, 'Visa Specialist');
    expect(p.jobTitlePresets, <String>['Flight Specialist']);
    expect(p.countries.single.code, 'OM');
    expect(p.allowedCountryCodes, <String>{'OM'});
    expect(p.modules.single.level, AccessLevel.write);

    final json = adminPermissionsUpdateToJson(
      const AdminPermissionsUpdate(
        jobTitle: 'Ops',
        allowedCountryCodes: <String>{'OM'},
        moduleLevels: <String, AccessLevel>{'e_visas': AccessLevel.none},
      ),
    );
    expect(json, <String, dynamic>{
      'job_title': 'Ops',
      'allowed_countries': <String>['OM'],
      'modules': <String, String>{'e_visas': 'none'},
    });
  });
}
