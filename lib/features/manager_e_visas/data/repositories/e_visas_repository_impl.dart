import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/data/datasources/e_visas_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/repositories/e_visas_repository.dart';

class EVisasRepositoryImpl implements EVisasRepository {
  const EVisasRepositoryImpl({required this.remoteDataSource});

  final EVisasRemoteDataSource remoteDataSource;

  @override
  Future<Result<EVisasOverviewEntity>> getApplications() =>
      _guard<EVisasOverviewEntity>(remoteDataSource.getApplications);

  @override
  Future<Result<EVisaApplicationDetailsEntity>> getApplication(String id) =>
      _guard<EVisaApplicationDetailsEntity>(
        () => remoteDataSource.getApplication(id),
      );

  @override
  Future<Result<void>> applyDecision({
    required String id,
    required ApprovalStatus status,
    required String notes,
  }) =>
      _guard<void>(
        () => remoteDataSource.applyDecision(
          id: id,
          status: status,
          notes: notes,
        ),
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
