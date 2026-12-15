import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';

enum EVisaReviewStatus { initial, loading, loaded, failure }

enum DecisionStatus { idle, submitting, success, failure }

class EVisaReviewState extends Equatable {
  const EVisaReviewState({
    this.status = EVisaReviewStatus.initial,
    this.details,
    this.selectedStatus,
    this.notes = '',
    this.decisionStatus = DecisionStatus.idle,
    this.errorMessage,
  });

  final EVisaReviewStatus status;
  final EVisaApplicationDetailsEntity? details;
  final ApprovalStatus? selectedStatus;
  final String notes;
  final DecisionStatus decisionStatus;
  final String? errorMessage;

  bool get isSubmitting => decisionStatus == DecisionStatus.submitting;

  EVisaReviewState copyWith({
    EVisaReviewStatus? status,
    EVisaApplicationDetailsEntity? details,
    ApprovalStatus? selectedStatus,
    String? notes,
    DecisionStatus? decisionStatus,
    String? errorMessage,
  }) =>
      EVisaReviewState(
        status: status ?? this.status,
        details: details ?? this.details,
        selectedStatus: selectedStatus ?? this.selectedStatus,
        notes: notes ?? this.notes,
        decisionStatus: decisionStatus ?? this.decisionStatus,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        details,
        selectedStatus,
        notes,
        decisionStatus,
        errorMessage,
      ];
}
