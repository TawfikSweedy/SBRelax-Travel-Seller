import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

abstract class ManagerApprovalsEvent extends Equatable {
  const ManagerApprovalsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class LoadManagerApprovals extends ManagerApprovalsEvent {
  const LoadManagerApprovals();
}

class RefreshManagerApprovals extends ManagerApprovalsEvent {
  const RefreshManagerApprovals();
}

/// [kind] null shows every application.
class ApprovalsFilterChanged extends ManagerApprovalsEvent {
  const ApprovalsFilterChanged(this.kind);

  final ApprovalKind? kind;

  @override
  List<Object?> get props => <Object?>[kind];
}
