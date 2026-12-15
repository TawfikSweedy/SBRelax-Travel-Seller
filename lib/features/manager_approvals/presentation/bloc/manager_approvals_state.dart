import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

enum ManagerApprovalsStatus { initial, loading, loaded, failure }

class ManagerApprovalsState extends Equatable {
  const ManagerApprovalsState({
    this.status = ManagerApprovalsStatus.initial,
    this.overview,
    this.filter,
    this.errorMessage,
  });

  final ManagerApprovalsStatus status;
  final ApprovalsOverviewEntity? overview;

  /// null = All.
  final ApprovalKind? filter;
  final String? errorMessage;

  List<ApprovalApplicationEntity> get visibleApplications {
    final all = overview?.applications ?? const <ApprovalApplicationEntity>[];
    if (filter == null) return all;
    return all.where((a) => a.kind == filter).toList();
  }

  ManagerApprovalsState copyWith({
    ManagerApprovalsStatus? status,
    ApprovalsOverviewEntity? overview,
    ApprovalKind? Function()? filter,
    String? errorMessage,
  }) {
    return ManagerApprovalsState(
      status: status ?? this.status,
      overview: overview ?? this.overview,
      filter: filter != null ? filter() : this.filter,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, overview, filter, errorMessage];
}
