import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/usecases/e_visa_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_state.dart';

class EVisaReviewBloc extends Bloc<EVisaReviewEvent, EVisaReviewState> {
  EVisaReviewBloc({
    required GetEVisaApplicationUseCase getApplication,
    required ApplyEVisaDecisionUseCase applyDecision,
  })  : _getApplication = getApplication,
        _applyDecision = applyDecision,
        super(const EVisaReviewState()) {
    on<LoadEVisaReview>(_onLoad, transformer: droppable());
    on<ReviewStatusSelected>(_onStatusSelected);
    on<ReviewNotesChanged>(_onNotesChanged);
    on<ReviewDecisionSubmitted>(_onSubmitted, transformer: droppable());
  }

  final GetEVisaApplicationUseCase _getApplication;
  final ApplyEVisaDecisionUseCase _applyDecision;

  Future<void> _onLoad(
    LoadEVisaReview event,
    Emitter<EVisaReviewState> emit,
  ) async {
    emit(state.copyWith(status: EVisaReviewStatus.loading));
    final result = await _getApplication(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: EVisaReviewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (details) => emit(
        state.copyWith(
          status: EVisaReviewStatus.loaded,
          details: details,
          selectedStatus: details.status,
          notes: details.reviewerNotes,
        ),
      ),
    );
  }

  void _onStatusSelected(
    ReviewStatusSelected event,
    Emitter<EVisaReviewState> emit,
  ) {
    emit(
      state.copyWith(
        selectedStatus: event.status,
        decisionStatus: DecisionStatus.idle,
      ),
    );
  }

  void _onNotesChanged(
    ReviewNotesChanged event,
    Emitter<EVisaReviewState> emit,
  ) {
    emit(
      state.copyWith(
        notes: event.notes,
        decisionStatus: DecisionStatus.idle,
      ),
    );
  }

  Future<void> _onSubmitted(
    ReviewDecisionSubmitted event,
    Emitter<EVisaReviewState> emit,
  ) async {
    final details = state.details;
    final selected = state.selectedStatus;
    if (details == null || selected == null) return;
    emit(state.copyWith(decisionStatus: DecisionStatus.submitting));
    final result = await _applyDecision(
      id: details.id,
      status: selected,
      notes: state.notes.trim(),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          decisionStatus: DecisionStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(decisionStatus: DecisionStatus.success)),
    );
  }
}
