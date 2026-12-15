import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';

class HotelListingReviewBloc
    extends Bloc<HotelListingReviewEvent, HotelListingReviewState> {
  HotelListingReviewBloc({
    required GetHotelListingUseCase getListing,
    required ApplyHotelDecisionUseCase applyDecision,
  })  : _getListing = getListing,
        _applyDecision = applyDecision,
        super(const HotelListingReviewState()) {
    on<LoadHotelListingReview>(_onLoad, transformer: droppable());
    on<HotelDecisionSelected>(_onDecisionSelected);
    on<HotelNotesChanged>(_onNotesChanged);
    on<HotelDecisionSubmitted>(_onSubmitted, transformer: droppable());
  }

  final GetHotelListingUseCase _getListing;
  final ApplyHotelDecisionUseCase _applyDecision;

  Future<void> _onLoad(
    LoadHotelListingReview event,
    Emitter<HotelListingReviewState> emit,
  ) async {
    emit(state.copyWith(status: HotelReviewLoadStatus.loading));
    final result = await _getListing(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HotelReviewLoadStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (details) => emit(
        state.copyWith(
          status: HotelReviewLoadStatus.loaded,
          details: details,
          selected: () => event.initialDecision ?? _currentDecision(details),
          notes: details.adminNotes,
        ),
      ),
    );
  }

  /// The option matching the listing's status; none for new or archived.
  static HotelDecision? _currentDecision(HotelListingDetailsEntity details) =>
      switch (details.status) {
        HotelListingStatus.approved => HotelDecision.approvePublish,
        HotelListingStatus.underReview => HotelDecision.putUnderReview,
        HotelListingStatus.rejected => HotelDecision.reject,
        HotelListingStatus.newSubmission || HotelListingStatus.archived => null,
      };

  void _onDecisionSelected(
    HotelDecisionSelected event,
    Emitter<HotelListingReviewState> emit,
  ) {
    emit(
      state.copyWith(
        selected: () => event.decision,
        submitStatus: ReviewSubmitStatus.idle,
      ),
    );
  }

  void _onNotesChanged(
    HotelNotesChanged event,
    Emitter<HotelListingReviewState> emit,
  ) {
    emit(
      state.copyWith(notes: event.notes, submitStatus: ReviewSubmitStatus.idle),
    );
  }

  Future<void> _onSubmitted(
    HotelDecisionSubmitted event,
    Emitter<HotelListingReviewState> emit,
  ) async {
    final details = state.details;
    final decision = state.selected;
    if (details == null || decision == null) return;
    emit(state.copyWith(submitStatus: ReviewSubmitStatus.submitting));
    final result = await _applyDecision(
      id: details.id,
      decision: decision,
      notes: state.notes.trim(),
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
