import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

enum AdminPermissionsStatus { initial, loading, loaded, failure }

/// Why the last save was not sent.
enum PermissionsInputError { jobTitle, countries }

class AdminPermissionsState extends Equatable {
  const AdminPermissionsState({
    this.status = AdminPermissionsStatus.initial,
    this.details,
    this.jobTitle = '',
    this.allowedCountryCodes = const <String>{},
    this.moduleLevels = const <String, AccessLevel>{},
    this.isSaving = false,
    this.saved = false,
    this.inputError,
    this.errorMessage,
    this.saveError,
  });

  final AdminPermissionsStatus status;

  /// As loaded; the fields below hold the edits.
  final AdminPermissionsEntity? details;
  final String jobTitle;
  final Set<String> allowedCountryCodes;
  final Map<String, AccessLevel> moduleLevels;
  final bool isSaving;

  /// Set once the save went through; the page closes on it.
  final bool saved;
  final PermissionsInputError? inputError;
  final String? errorMessage;
  final String? saveError;

  bool get canEdit => details?.canEdit ?? false;

  bool get allCountriesSelected {
    final countries = details?.countries ?? const <AllowedCountryEntity>[];
    return countries.isNotEmpty &&
        countries.every((c) => allowedCountryCodes.contains(c.code));
  }

  AccessLevel levelOf(String moduleKey) =>
      moduleLevels[moduleKey] ?? AccessLevel.none;

  bool get isDirty {
    final d = details;
    if (d == null) return false;
    final sameCountries =
        allowedCountryCodes.length == d.allowedCountryCodes.length &&
            allowedCountryCodes.containsAll(d.allowedCountryCodes);
    return jobTitle.trim() != d.jobTitle ||
        !sameCountries ||
        d.modules.any((m) => levelOf(m.key) != m.level);
  }

  AdminPermissionsState copyWith({
    AdminPermissionsStatus? status,
    AdminPermissionsEntity? details,
    String? jobTitle,
    Set<String>? allowedCountryCodes,
    Map<String, AccessLevel>? moduleLevels,
    bool? isSaving,
    bool? saved,
    PermissionsInputError? Function()? inputError,
    String? Function()? errorMessage,
    String? Function()? saveError,
  }) =>
      AdminPermissionsState(
        status: status ?? this.status,
        details: details ?? this.details,
        jobTitle: jobTitle ?? this.jobTitle,
        allowedCountryCodes: allowedCountryCodes ?? this.allowedCountryCodes,
        moduleLevels: moduleLevels ?? this.moduleLevels,
        isSaving: isSaving ?? this.isSaving,
        saved: saved ?? this.saved,
        inputError: inputError != null ? inputError() : this.inputError,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
        saveError: saveError != null ? saveError() : this.saveError,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        details,
        jobTitle,
        allowedCountryCodes,
        moduleLevels,
        isSaving,
        saved,
        inputError,
        errorMessage,
        saveError,
      ];
}
