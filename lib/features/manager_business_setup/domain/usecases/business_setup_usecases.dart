import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/repositories/business_setup_repository.dart';

class GetBusinessSetupRequestsUseCase {
  const GetBusinessSetupRequestsUseCase(this.repository);

  final BusinessSetupRepository repository;

  Future<Result<BusinessSetupOverviewEntity>> call() =>
      repository.getRequests();
}

class GetCompanyRequestUseCase {
  const GetCompanyRequestUseCase(this.repository);

  final BusinessSetupRepository repository;

  Future<Result<CompanyRequestDetailsEntity>> call(String id) =>
      repository.getRequest(id);
}

class SaveCompanyRequestStatusUseCase {
  const SaveCompanyRequestStatusUseCase(this.repository);

  final BusinessSetupRepository repository;

  Future<Result<void>> call({
    required String id,
    required ApprovalStatus status,
    required String advisorNotes,
  }) =>
      repository.saveStatus(
        id: id,
        status: status,
        advisorNotes: advisorNotes,
      );
}

class SendCompanyRequestAttachmentUseCase {
  const SendCompanyRequestAttachmentUseCase(this.repository);

  final BusinessSetupRepository repository;

  Future<Result<void>> call({
    required String id,
    required EmailAttachment attachment,
    required String subject,
    required String message,
  }) =>
      repository.sendAttachment(
        id: id,
        attachment: attachment,
        subject: subject,
        message: message,
      );
}
