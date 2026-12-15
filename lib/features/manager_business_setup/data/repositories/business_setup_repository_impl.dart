import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/data/datasources/business_setup_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/repositories/business_setup_repository.dart';

class BusinessSetupRepositoryImpl implements BusinessSetupRepository {
  const BusinessSetupRepositoryImpl({required this.remoteDataSource});

  final BusinessSetupRemoteDataSource remoteDataSource;

  @override
  Future<Result<BusinessSetupOverviewEntity>> getRequests() =>
      _guard<BusinessSetupOverviewEntity>(remoteDataSource.getRequests);

  @override
  Future<Result<CompanyRequestDetailsEntity>> getRequest(String id) =>
      _guard<CompanyRequestDetailsEntity>(
        () => remoteDataSource.getRequest(id),
      );

  @override
  Future<Result<void>> saveStatus({
    required String id,
    required ApprovalStatus status,
    required String advisorNotes,
  }) =>
      _guard<void>(
        () => remoteDataSource.saveStatus(
          id: id,
          status: status,
          advisorNotes: advisorNotes,
        ),
      );

  @override
  Future<Result<void>> sendAttachment({
    required String id,
    required EmailAttachment attachment,
    required String subject,
    required String message,
  }) =>
      _guard<void>(
        () => remoteDataSource.sendAttachment(
          id: id,
          attachment: attachment,
          subject: subject,
          message: message,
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
