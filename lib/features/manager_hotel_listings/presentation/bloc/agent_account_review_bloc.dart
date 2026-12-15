import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';

class AgentAccountReviewBloc
    extends Bloc<AgentAccountReviewEvent, AgentAccountReviewState> {
  AgentAccountReviewBloc({
    required GetAgentAccountUseCase getAccount,
    required ApplyAgentDecisionUseCase applyDecision,
  })  : _getAccount = getAccount,
        _applyDecision = applyDecision,
        super(const AgentAccountReviewState()) {
    on<LoadAgentAccountReview>(_onLoad, transformer: droppable());
    on<AgentDecisionSelected>(_onDecisionSelected);
    on<AgentNotesChanged>(_onNotesChanged);
    on<AgentDecisionSubmitted>(_onSubmitted, transformer: droppable());
  }

  final GetAgentAccountUseCase _getAccount;
  final ApplyAgentDecisionUseCase _applyDecision;

  Future<void> _onLoad(
    LoadAgentAccountReview event,
    Emitter<AgentAccountReviewState> emit,
  ) async {
    emit(state.copyWith(status: AgentReviewLoadStatus.loading));
    final result = await _getAccount(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AgentReviewLoadStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (account) => emit(
        state.copyWith(
          status: AgentReviewLoadStatus.loaded,
          account: account,
          selected: () => event.initialDecision ?? _currentDecision(account),
          notes: account.adminNotes,
        ),
      ),
    );
  }

  /// The option matching the account's status; none while it awaits review.
  static AgentDecision? _currentDecision(AgentAccountEntity account) =>
      switch (account.status) {
        AgentAccountStatus.active => AgentDecision.approve,
        AgentAccountStatus.suspended => AgentDecision.suspend,
        AgentAccountStatus.rejected => AgentDecision.reject,
        AgentAccountStatus.pendingEmail ||
        AgentAccountStatus.pendingReview =>
          null,
      };

  void _onDecisionSelected(
    AgentDecisionSelected event,
    Emitter<AgentAccountReviewState> emit,
  ) {
    emit(
      state.copyWith(
        selected: () => event.decision,
        submitStatus: ReviewSubmitStatus.idle,
        decisionError: () => null,
      ),
    );
  }

  void _onNotesChanged(
    AgentNotesChanged event,
    Emitter<AgentAccountReviewState> emit,
  ) {
    final clearsReasonError =
        state.decisionError == AgentDecisionError.reasonRequired &&
            event.notes.trim().isNotEmpty;
    emit(
      state.copyWith(
        notes: event.notes,
        submitStatus: ReviewSubmitStatus.idle,
        decisionError: clearsReasonError ? () => null : null,
      ),
    );
  }

  Future<void> _onSubmitted(
    AgentDecisionSubmitted event,
    Emitter<AgentAccountReviewState> emit,
  ) async {
    final account = state.account;
    final decision = state.selected;
    if (account == null || decision == null) return;

    final notes = state.notes.trim();
    final error = switch (decision) {
      AgentDecision.reject when notes.isEmpty =>
        AgentDecisionError.reasonRequired,
      AgentDecision.approve when !account.emailVerified =>
        AgentDecisionError.emailNotVerified,
      _ => null,
    };
    if (error != null) {
      emit(
        state.copyWith(
          submitStatus: ReviewSubmitStatus.failure,
          decisionError: () => error,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        submitStatus: ReviewSubmitStatus.submitting,
        decisionError: () => null,
      ),
    );
    final result = await _applyDecision(
      id: account.id,
      decision: decision,
      notes: notes,
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          submitStatus: ReviewSubmitStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(submitStatus: ReviewSubmitStatus.success)),
    );
  }
}
