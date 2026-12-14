import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/datasources/home_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({required this.remoteDataSource});

  final HomeRemoteDataSource remoteDataSource;

  @override
  Future<Result<HomeOverviewEntity>> getHomeOverview() async {
    try {
      final data = await remoteDataSource.getHomeOverview();
      return Success<HomeOverviewEntity>(data);
    } on ServerException catch (e) {
      return Error<HomeOverviewEntity>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<HomeOverviewEntity>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<HomeOverviewEntity>(UnexpectedFailure());
    }
  }
}
