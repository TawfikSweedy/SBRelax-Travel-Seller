import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

abstract class ManagerApprovalsRepository {
  Future<Result<ApprovalsOverviewEntity>> getPendingApprovals();
}
