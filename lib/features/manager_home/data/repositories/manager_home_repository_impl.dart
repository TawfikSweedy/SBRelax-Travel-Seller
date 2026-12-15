import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/data/datasources/manager_home_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/repositories/manager_home_repository.dart';

class ManagerHomeRepositoryImpl implements ManagerHomeRepository {
  const ManagerHomeRepositoryImpl({required this.remoteDataSource});

  final ManagerHomeRemoteDataSource remoteDataSource;

  @override
  Future<Result<ManagerHomeOverviewEntity>> getOverview() async {
    try {
      final data = await remoteDataSource.getOverview();
      return Success<ManagerHomeOverviewEntity>(data);
    } on ServerException catch (e) {
      return Error<ManagerHomeOverviewEntity>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<ManagerHomeOverviewEntity>(
        NetworkFailure(message: e.message),
      );
    } catch (_) {
      return const Error<ManagerHomeOverviewEntity>(UnexpectedFailure());
    }
  }
}
