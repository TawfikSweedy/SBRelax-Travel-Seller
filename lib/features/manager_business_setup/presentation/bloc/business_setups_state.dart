import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

enum BusinessSetupsStatus { initial, loading, loaded, failure }

class BusinessSetupsState extends Equatable {
  const BusinessSetupsState({
    this.status = BusinessSetupsStatus.initial,
    this.overview,
    this.filter,
    this.errorMessage,
  });

  final BusinessSetupsStatus status;
  final BusinessSetupOverviewEntity? overview;
  final ApprovalStatus? filter;
  final String? errorMessage;

  List<ApprovalApplicationEntity> get visibleRequests {
    final all = overview?.requests ?? const <ApprovalApplicationEntity>[];
    final f = filter;
    return f == null ? all : all.where((r) => r.status == f).toList();
  }

  BusinessSetupsState copyWith({
    BusinessSetupsStatus? status,
    BusinessSetupOverviewEntity? overview,
    ApprovalStatus? Function()? filter,
    String? errorMessage,
  }) =>
      BusinessSetupsState(
        status: status ?? this.status,
        overview: overview ?? this.overview,
        filter: filter != null ? filter() : this.filter,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[status, overview, filter, errorMessage];
}
