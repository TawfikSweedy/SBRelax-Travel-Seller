import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/datasources/manager_approvals_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/repositories/manager_approvals_repository.dart';

class ManagerApprovalsRepositoryImpl implements ManagerApprovalsRepository {
  const ManagerApprovalsRepositoryImpl({required this.remoteDataSource});

  final ManagerApprovalsRemoteDataSource remoteDataSource;

  @override
  Future<Result<ApprovalsOverviewEntity>> getPendingApprovals() async {
    try {
      return Success<ApprovalsOverviewEntity>(
        await remoteDataSource.getPendingApprovals(),
      );
    } on ServerException catch (e) {
      return Error<ApprovalsOverviewEntity>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<ApprovalsOverviewEntity>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<ApprovalsOverviewEntity>(UnexpectedFailure());
    }
  }
}
