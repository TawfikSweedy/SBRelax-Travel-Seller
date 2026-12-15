import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';

abstract class EVisasRepository {
  Future<Result<EVisasOverviewEntity>> getApplications();

  Future<Result<EVisaApplicationDetailsEntity>> getApplication(String id);

  /// Sets the application's status and the reviewer's notes.
  Future<Result<void>> applyDecision({
    required String id,
    required ApprovalStatus status,
    required String notes,
  });
}
