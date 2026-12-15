import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/repositories/e_visas_repository.dart';

class GetEVisaApplicationsUseCase {
  const GetEVisaApplicationsUseCase(this.repository);

  final EVisasRepository repository;

  Future<Result<EVisasOverviewEntity>> call() => repository.getApplications();
}

class GetEVisaApplicationUseCase {
  const GetEVisaApplicationUseCase(this.repository);

  final EVisasRepository repository;

  Future<Result<EVisaApplicationDetailsEntity>> call(String id) =>
      repository.getApplication(id);
}

class ApplyEVisaDecisionUseCase {
  const ApplyEVisaDecisionUseCase(this.repository);

  final EVisasRepository repository;

  Future<Result<void>> call({
    required String id,
    required ApprovalStatus status,
    required String notes,
  }) =>
      repository.applyDecision(id: id, status: status, notes: notes);
}
