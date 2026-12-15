import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

abstract class BusinessSetupRepository {
  Future<Result<BusinessSetupOverviewEntity>> getRequests();

  Future<Result<CompanyRequestDetailsEntity>> getRequest(String id);

  /// Saves the workflow status and the note the customer sees.
  Future<Result<void>> saveStatus({
    required String id,
    required ApprovalStatus status,
    required String advisorNotes,
  });

  /// Emails [attachment] to the address stored on the request.
  Future<Result<void>> sendAttachment({
    required String id,
    required EmailAttachment attachment,
    required String subject,
    required String message,
  });
}
