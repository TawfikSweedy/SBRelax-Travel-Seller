import 'package:equatable/equatable.dart';

/// Dashboard role of an account.
enum AdminRole { superAdmin, admin, user }

/// How much of one module an admin may use.
enum AccessLevel { none, read, write }

/// One account on the admin team.
class AdminAccountEntity extends Equatable {
  const AdminAccountEntity({
    required this.id,
    required this.fullName,
    required this.jobTitle,
    required this.email,
    required this.role,
    required this.isActive,
    required this.isCurrentUser,
    this.lastLoginAt,
    this.createdAt,
  });

  final String id;
  final String fullName;
  final String jobTitle;
  final String email;
  final AdminRole role;
  final bool isActive;

  /// The signed-in admin: shows the "You" badge and has no permissions
  /// button.
  final bool isCurrentUser;
  final DateTime? lastLoginAt;
  final DateTime? createdAt;

  /// Up to two initials, e.g. "SK" for Sara Khalil.
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'))
      ..removeWhere((p) => p.isEmpty);
    if (parts.isEmpty) return '?';
    final first = String.fromCharCode(parts.first.runes.first);
    if (parts.length == 1) return first.toUpperCase();
    return (first + String.fromCharCode(parts.last.runes.first)).toUpperCase();
  }

  /// Super admins can't be restricted; only other admins have a
  /// permissions page.
  bool get canAssignPermissions => !isCurrentUser && role == AdminRole.admin;

  AdminAccountEntity copyWith({String? jobTitle}) => AdminAccountEntity(
        id: id,
        fullName: fullName,
        jobTitle: jobTitle ?? this.jobTitle,
        email: email,
        role: role,
        isActive: isActive,
        isCurrentUser: isCurrentUser,
        lastLoginAt: lastLoginAt,
        createdAt: createdAt,
      );

  @override
  List<Object?> get props => <Object?>[
        id,
        fullName,
        jobTitle,
        email,
        role,
        isActive,
        isCurrentUser,
        lastLoginAt,
        createdAt,
      ];
}

/// A country an admin's services can be limited to.
class AllowedCountryEntity extends Equatable {
  const AllowedCountryEntity({required this.code, required this.name});

  /// ISO code, e.g. "OM".
  final String code;
  final String name;

  @override
  List<Object?> get props => <Object?>[code, name];
}

/// One module row on the permissions page.
class ModulePermissionEntity extends Equatable {
  const ModulePermissionEntity({
    required this.key,
    required this.name,
    required this.level,
  });

  /// API key, e.g. `e_visas`.
  final String key;

  /// Name from the API, used when the key has no translation.
  final String name;
  final AccessLevel level;

  ModulePermissionEntity copyWith({AccessLevel? level}) =>
      ModulePermissionEntity(key: key, name: name, level: level ?? this.level);

  @override
  List<Object?> get props => <Object?>[key, name, level];
}

/// Everything on the "Permissions & Job Title Assignment" page.
class AdminPermissionsEntity extends Equatable {
  const AdminPermissionsEntity({
    required this.admin,
    required this.viewerAccess,
    required this.jobTitle,
    required this.jobTitlePresets,
    required this.countries,
    required this.allowedCountryCodes,
    required this.modules,
  });

  final AdminAccountEntity admin;

  /// The signed-in admin's own access to Roles & Permissions. Only
  /// [AccessLevel.write] may change anything here.
  final AccessLevel viewerAccess;
  final String jobTitle;
  final List<String> jobTitlePresets;

  /// Every country that can be allowed.
  final List<AllowedCountryEntity> countries;
  final Set<String> allowedCountryCodes;
  final List<ModulePermissionEntity> modules;

  bool get canEdit => viewerAccess == AccessLevel.write;

  @override
  List<Object?> get props => <Object?>[
        admin,
        viewerAccess,
        jobTitle,
        jobTitlePresets,
        countries,
        allowedCountryCodes,
        modules,
      ];
}

/// What is sent when the permissions are saved.
class AdminPermissionsUpdate extends Equatable {
  const AdminPermissionsUpdate({
    required this.jobTitle,
    required this.allowedCountryCodes,
    required this.moduleLevels,
  });

  final String jobTitle;
  final Set<String> allowedCountryCodes;

  /// Module key to level.
  final Map<String, AccessLevel> moduleLevels;

  @override
  List<Object?> get props =>
      <Object?>[jobTitle, allowedCountryCodes, moduleLevels];
}
