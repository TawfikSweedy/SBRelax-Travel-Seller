import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';

enum AgentReviewLoadStatus { initial, loading, loaded, failure }

/// Why a decision can't be applied yet.
enum AgentDecisionError {
  /// A rejection needs a reason; it's emailed to the agent.
  reasonRequired,

  /// Only agents with a verified email can be activated.
  emailNotVerified,
}

class AgentAccountReviewState extends Equatable {
  const AgentAccountReviewState({
    this.status = AgentReviewLoadStatus.initial,
    this.account,
    this.selected,
    this.notes = '',
    this.submitStatus = ReviewSubmitStatus.idle,
    this.decisionError,
    this.errorMessage,
  });

  final AgentReviewLoadStatus status;
  final AgentAccountEntity? account;
  final AgentDecision? selected;
  final String notes;
  final ReviewSubmitStatus submitStatus;
  final AgentDecisionError? decisionError;
  final String? errorMessage;

  bool get isSubmitting => submitStatus == ReviewSubmitStatus.submitting;

  AgentAccountReviewState copyWith({
    AgentReviewLoadStatus? status,
    AgentAccountEntity? account,
    AgentDecision? Function()? selected,
    String? notes,
    ReviewSubmitStatus? submitStatus,
    AgentDecisionError? Function()? decisionError,
    String? errorMessage,
  }) =>
      AgentAccountReviewState(
        status: status ?? this.status,
        account: account ?? this.account,
        selected: selected != null ? selected() : this.selected,
        notes: notes ?? this.notes,
        submitStatus: submitStatus ?? this.submitStatus,
        decisionError:
            decisionError != null ? decisionError() : this.decisionError,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        account,
        selected,
        notes,
        submitStatus,
        decisionError,
        errorMessage,
      ];
}
