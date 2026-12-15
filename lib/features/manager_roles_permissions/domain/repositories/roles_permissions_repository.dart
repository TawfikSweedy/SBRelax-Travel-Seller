import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';

abstract class RolesPermissionsRepository {
  Future<Result<List<AdminAccountEntity>>> getAdminTeam();

  Future<Result<AdminPermissionsEntity>> getAdminPermissions(String adminId);

  Future<Result<void>> updateAdminPermissions(
    String adminId,
    AdminPermissionsUpdate update,
  );
}
