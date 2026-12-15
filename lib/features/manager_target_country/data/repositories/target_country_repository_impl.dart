import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/data/datasources/target_country_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/entities/target_country_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/repositories/target_country_repository.dart';

class TargetCountryRepositoryImpl implements TargetCountryRepository {
  const TargetCountryRepositoryImpl({required this.remoteDataSource});

  final TargetCountryRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<TargetCountryEntity>>> getCountries() async {
    try {
      return Success<List<TargetCountryEntity>>(
        await remoteDataSource.getCountries(),
      );
    } on ServerException catch (e) {
      return Error<List<TargetCountryEntity>>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<List<TargetCountryEntity>>(
        NetworkFailure(message: e.message),
      );
    } catch (_) {
      return const Error<List<TargetCountryEntity>>(UnexpectedFailure());
    }
  }
}
