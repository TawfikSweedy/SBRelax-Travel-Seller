import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/data/datasources/manager_modules_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/repositories/manager_modules_repository.dart';

class ManagerModulesRepositoryImpl implements ManagerModulesRepository {
  const ManagerModulesRepositoryImpl({required this.remoteDataSource});

  final ManagerModulesRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<ManagerModuleEntity>>> getModules() async {
    try {
      return Success<List<ManagerModuleEntity>>(
        await remoteDataSource.getModules(),
      );
    } on ServerException catch (e) {
      return Error<List<ManagerModuleEntity>>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<List<ManagerModuleEntity>>(
        NetworkFailure(message: e.message),
      );
    } catch (_) {
      return const Error<List<ManagerModuleEntity>>(UnexpectedFailure());
    }
  }
}
