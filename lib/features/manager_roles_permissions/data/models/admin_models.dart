import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

String _string(dynamic value) => value == null ? '' : value.toString();

DateTime? _dateOrNull(dynamic value) =>
    value is String ? DateTime.tryParse(value)?.toLocal() : null;

bool _bool(dynamic value) => switch (value) {
      final bool b => b,
      final num n => n != 0,
      final String s => s == 'true' || s == '1' || s == 'active',
      _ => false,
    };

/// `super_admin`, `super-admin` and `superAdmin` all read as super admin.
AdminRole adminRoleFromJson(dynamic value) {
  final role = _string(value).toLowerCase().replaceAll(RegExp('[^a-z]'), '');
  return switch (role) {
    'superadmin' => AdminRole.superAdmin,
    'admin' => AdminRole.admin,
    _ => AdminRole.user,
  };
}

/// Unknown values fall back to no access, the safe side.
AccessLevel accessLevelFromJson(dynamic value) {
  final level = _string(value).toLowerCase().replaceAll(RegExp('[^a-z]'), '');
  return switch (level) {
    'read' => AccessLevel.read,
    'write' || 'writereply' || 'full' => AccessLevel.write,
    _ => AccessLevel.none,
  };
}

String accessLevelToJson(AccessLevel level) => switch (level) {
      AccessLevel.none => 'none',
      AccessLevel.read => 'read',
      AccessLevel.write => 'write',
    };

class AdminAccountModel extends AdminAccountEntity {
  const AdminAccountModel({
    required super.id,
    required super.fullName,
    required super.jobTitle,
    required super.email,
    required super.role,
    required super.isActive,
    required super.isCurrentUser,
    super.lastLoginAt,
    super.createdAt,
  });

  factory AdminAccountModel.fromJson(Map<String, dynamic> json) {
    final status = json['status'];
    return AdminAccountModel(
      id: _string(json['id']),
      fullName: _string(json['full_name'] ?? json['name']),
      jobTitle: _string(json['job_title']),
      email: _string(json['email']),
      role: adminRoleFromJson(json['role']),
      isActive: json.containsKey('is_active')
          ? _bool(json['is_active'])
          : status == null || _bool(status),
      isCurrentUser: _bool(json['is_current_user'] ?? json['is_me']),
      lastLoginAt: _dateOrNull(json['last_login_at']),
      createdAt: _dateOrNull(json['created_at']),
    );
  }
}

/// Accepts a bare list or `{admins: [...]}`.
List<AdminAccountModel> adminTeamFromJson(dynamic data) {
  final list = data is Map<String, dynamic> ? data['admins'] : data;
  if (list is! List) return const <AdminAccountModel>[];
  return list
      .whereType<Map<String, dynamic>>()
      .map(AdminAccountModel.fromJson)
      .toList();
}

class AdminPermissionsModel extends AdminPermissionsEntity {
  const AdminPermissionsModel({
    required super.admin,
    required super.viewerAccess,
    required super.jobTitle,
    required super.jobTitlePresets,
    required super.countries,
    required super.allowedCountryCodes,
    required super.modules,
  });

  factory AdminPermissionsModel.fromJson(Map<String, dynamic> json) {
    final admin = json['admin'];
    final account = AdminAccountModel.fromJson(
      admin is Map<String, dynamic> ? admin : const <String, dynamic>{},
    );
    final presets = json['job_title_presets'];
    final countries = json['countries'];
    final allowed = json['allowed_countries'];
    final modules = json['modules'];

    return AdminPermissionsModel(
      admin: account,
      viewerAccess: accessLevelFromJson(json['viewer_access']),
      jobTitle: _string(json['job_title'] ?? account.jobTitle),
      jobTitlePresets: presets is List
          ? presets.map(_string).where((p) => p.isNotEmpty).toList()
          : const <String>[],
      countries: countries is List
          ? countries
              .whereType<Map<String, dynamic>>()
              .map(
                (c) => AllowedCountryEntity(
                  code: _string(c['code']).toUpperCase(),
                  name: _string(c['name']),
                ),
              )
              .where((c) => c.code.isNotEmpty)
              .toList()
          : const <AllowedCountryEntity>[],
      allowedCountryCodes: allowed is List
          ? allowed.map((c) => _string(c).toUpperCase()).toSet()
          : const <String>{},
      modules: modules is List
          ? modules
              .whereType<Map<String, dynamic>>()
              .map(
                (m) => ModulePermissionEntity(
                  key: _string(m['key']),
                  name: _string(m['name']),
                  level: accessLevelFromJson(m['level']),
                ),
              )
              .where((m) => m.key.isNotEmpty)
              .toList()
          : const <ModulePermissionEntity>[],
    );
  }
}

Map<String, dynamic> adminPermissionsUpdateToJson(
  AdminPermissionsUpdate update,
) =>
    <String, dynamic>{
      'job_title': update.jobTitle,
      'allowed_countries': update.allowedCountryCodes.toList(),
      'modules': <String, String>{
        for (final entry in update.moduleLevels.entries)
          entry.key: accessLevelToJson(entry.value),
      },
    };
