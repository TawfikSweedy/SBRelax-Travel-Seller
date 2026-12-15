import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';

enum EVisasStatus { initial, loading, loaded, failure }

class EVisasState extends Equatable {
  const EVisasState({
    this.status = EVisasStatus.initial,
    this.overview,
    this.filter,
    this.errorMessage,
  });

  final EVisasStatus status;
  final EVisasOverviewEntity? overview;
  final ApprovalStatus? filter;
  final String? errorMessage;

  List<ApprovalApplicationEntity> get visibleApplications {
    final all = overview?.applications ?? const <ApprovalApplicationEntity>[];
    final f = filter;
    return f == null ? all : all.where((a) => a.status == f).toList();
  }

  EVisasState copyWith({
    EVisasStatus? status,
    EVisasOverviewEntity? overview,
    ApprovalStatus? Function()? filter,
    String? errorMessage,
  }) =>
      EVisasState(
        status: status ?? this.status,
        overview: overview ?? this.overview,
        filter: filter != null ? filter() : this.filter,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[status, overview, filter, errorMessage];
}
