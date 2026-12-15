import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';

sealed class AgentAccountReviewEvent extends Equatable {
  const AgentAccountReviewEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// [initialDecision] preselects an option, e.g. from a card's quick button.
final class LoadAgentAccountReview extends AgentAccountReviewEvent {
  const LoadAgentAccountReview(this.id, {this.initialDecision});

  final String id;
  final AgentDecision? initialDecision;

  @override
  List<Object?> get props => <Object?>[id, initialDecision];
}

final class AgentDecisionSelected extends AgentAccountReviewEvent {
  const AgentDecisionSelected(this.decision);

  final AgentDecision decision;

  @override
  List<Object?> get props => <Object?>[decision];
}

final class AgentNotesChanged extends AgentAccountReviewEvent {
  const AgentNotesChanged(this.notes);

  final String notes;

  @override
  List<Object?> get props => <Object?>[notes];
}

final class AgentDecisionSubmitted extends AgentAccountReviewEvent {
  const AgentDecisionSubmitted();
}
