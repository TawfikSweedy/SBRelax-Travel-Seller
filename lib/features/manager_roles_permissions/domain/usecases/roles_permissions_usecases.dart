import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/repositories/roles_permissions_repository.dart';

class GetAdminTeamUseCase {
  const GetAdminTeamUseCase(this.repository);

  final RolesPermissionsRepository repository;

  Future<Result<List<AdminAccountEntity>>> call() => repository.getAdminTeam();
}

class GetAdminPermissionsUseCase {
  const GetAdminPermissionsUseCase(this.repository);

  final RolesPermissionsRepository repository;

  Future<Result<AdminPermissionsEntity>> call(String adminId) =>
      repository.getAdminPermissions(adminId);
}

class UpdateAdminPermissionsUseCase {
  const UpdateAdminPermissionsUseCase(this.repository);

  final RolesPermissionsRepository repository;

  Future<Result<void>> call(String adminId, AdminPermissionsUpdate update) =>
      repository.updateAdminPermissions(adminId, update);
}
