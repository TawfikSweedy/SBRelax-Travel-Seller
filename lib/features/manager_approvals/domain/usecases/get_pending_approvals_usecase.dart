import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/repositories/manager_approvals_repository.dart';

class GetPendingApprovalsUseCase {
  const GetPendingApprovalsUseCase(this.repository);

  final ManagerApprovalsRepository repository;

  Future<Result<ApprovalsOverviewEntity>> call() =>
      repository.getPendingApprovals();
}
