import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

sealed class AdminPermissionsEvent extends Equatable {
  const AdminPermissionsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class LoadAdminPermissions extends AdminPermissionsEvent {
  const LoadAdminPermissions(this.adminId);

  final String adminId;

  @override
  List<Object?> get props => <Object?>[adminId];
}

/// Typing in the field and tapping a quick preset.
final class JobTitleChanged extends AdminPermissionsEvent {
  const JobTitleChanged(this.jobTitle);

  final String jobTitle;

  @override
  List<Object?> get props => <Object?>[jobTitle];
}

final class AllowedCountryToggled extends AdminPermissionsEvent {
  const AllowedCountryToggled(this.code);

  final String code;

  @override
  List<Object?> get props => <Object?>[code];
}

/// Selects every country, or clears them all when all are selected.
final class AllCountriesToggled extends AdminPermissionsEvent {
  const AllCountriesToggled();
}

final class ModuleLevelChanged extends AdminPermissionsEvent {
  const ModuleLevelChanged(this.moduleKey, this.level);

  final String moduleKey;
  final AccessLevel level;

  @override
  List<Object?> get props => <Object?>[moduleKey, level];
}

final class SavePermissionsRequested extends AdminPermissionsEvent {
  const SavePermissionsRequested();
}
