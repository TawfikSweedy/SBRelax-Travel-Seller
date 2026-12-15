import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/usecases/car_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_state.dart';

class CarListingReviewBloc
    extends Bloc<CarListingReviewEvent, CarListingReviewState> {
  CarListingReviewBloc({
    required GetCarListingUseCase getListing,
    required SaveCarDecisionUseCase saveDecision,
  })  : _getListing = getListing,
        _saveDecision = saveDecision,
        super(const CarListingReviewState()) {
    on<LoadCarListingReview>(_onLoad, transformer: droppable());
    on<CarStatusSelected>(_onStatusSelected);
    on<CarNotesChanged>(_onNotesChanged);
    on<CarDecisionSaved>(_onSaved, transformer: droppable());
  }

  final GetCarListingUseCase _getListing;
  final SaveCarDecisionUseCase _saveDecision;

  Future<void> _onLoad(
    LoadCarListingReview event,
    Emitter<CarListingReviewState> emit,
  ) async {
    emit(state.copyWith(status: CarReviewLoadStatus.loading));
    final result = await _getListing(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CarReviewLoadStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      // The listing's current status starts selected.
      (details) => emit(
        state.copyWith(
          status: CarReviewLoadStatus.loaded,
          details: details,
          selected: details.status,
          notes: details.adminNotes,
          errorMessage: () => null,
        ),
      ),
    );
  }

  void _onStatusSelected(
    CarStatusSelected event,
    Emitter<CarListingReviewState> emit,
  ) {
    emit(
      state.copyWith(
        selected: event.status,
        saveStatus: CarDecisionSaveStatus.idle,
        reasonRequired: false,
      ),
    );
  }

  void _onNotesChanged(
    CarNotesChanged event,
    Emitter<CarListingReviewState> emit,
  ) {
    emit(
      state.copyWith(
        notes: event.notes,
        saveStatus: CarDecisionSaveStatus.idle,
        reasonRequired: state.reasonRequired && event.notes.trim().isEmpty,
      ),
    );
  }

  Future<void> _onSaved(
    CarDecisionSaved event,
    Emitter<CarListingReviewState> emit,
  ) async {
    final details = state.details;
    final status = state.selected;
    if (details == null || status == null) return;
    final notes = state.notes.trim();
    if (status == CarListingStatus.rejected && notes.isEmpty) {
      emit(
        state.copyWith(
          saveStatus: CarDecisionSaveStatus.failure,
          reasonRequired: true,
          errorMessage: () => null,
        ),
      );
      return;
    }
    emit(state.copyWith(saveStatus: CarDecisionSaveStatus.saving));
    final result =
        await _saveDecision(id: details.id, status: status, notes: notes);
    result.fold(
      (failure) => emit(
        state.copyWith(
          saveStatus: CarDecisionSaveStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (_) => emit(state.copyWith(saveStatus: CarDecisionSaveStatus.success)),
    );
  }
}
