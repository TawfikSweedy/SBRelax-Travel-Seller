import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

enum AdminTeamStatus { initial, loading, loaded, failure }

class AdminTeamState extends Equatable {
  const AdminTeamState({
    this.status = AdminTeamStatus.initial,
    this.admins = const <AdminAccountEntity>[],
    this.errorMessage,
  });

  final AdminTeamStatus status;
  final List<AdminAccountEntity> admins;
  final String? errorMessage;

  AdminTeamState copyWith({
    AdminTeamStatus? status,
    List<AdminAccountEntity>? admins,
    String? Function()? errorMessage,
  }) =>
      AdminTeamState(
        status: status ?? this.status,
        admins: admins ?? this.admins,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[status, admins, errorMessage];
}
