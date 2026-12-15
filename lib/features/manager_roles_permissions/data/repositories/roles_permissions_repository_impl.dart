import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/data/datasources/roles_permissions_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/repositories/roles_permissions_repository.dart';

class RolesPermissionsRepositoryImpl implements RolesPermissionsRepository {
  const RolesPermissionsRepositoryImpl({required this.remoteDataSource});

  final RolesPermissionsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<AdminAccountEntity>>> getAdminTeam() =>
      _guard<List<AdminAccountEntity>>(remoteDataSource.getAdminTeam);

  @override
  Future<Result<AdminPermissionsEntity>> getAdminPermissions(String adminId) =>
      _guard<AdminPermissionsEntity>(
        () => remoteDataSource.getAdminPermissions(adminId),
      );

  @override
  Future<Result<void>> updateAdminPermissions(
    String adminId,
    AdminPermissionsUpdate update,
  ) =>
      _guard<void>(
        () => remoteDataSource.updateAdminPermissions(adminId, update),
      );

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Success<T>(await call());
    } on ServerException catch (e) {
      return Error<T>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<T>(NetworkFailure(message: e.message));
    } catch (_) {
      return Error<T>(const UnexpectedFailure());
    }
  }
}
