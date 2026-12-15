import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

enum CarReviewLoadStatus { initial, loading, loaded, failure }

enum CarDecisionSaveStatus { idle, saving, success, failure }

class CarListingReviewState extends Equatable {
  const CarListingReviewState({
    this.status = CarReviewLoadStatus.initial,
    this.details,
    this.selected,
    this.notes = '',
    this.saveStatus = CarDecisionSaveStatus.idle,
    this.reasonRequired = false,
    this.errorMessage,
  });

  final CarReviewLoadStatus status;
  final CarListingDetailsEntity? details;
  final CarListingStatus? selected;
  final String notes;
  final CarDecisionSaveStatus saveStatus;

  /// Rejecting needs a reason in the notes.
  final bool reasonRequired;
  final String? errorMessage;

  bool get isSaving => saveStatus == CarDecisionSaveStatus.saving;

  CarListingReviewState copyWith({
    CarReviewLoadStatus? status,
    CarListingDetailsEntity? details,
    CarListingStatus? selected,
    String? notes,
    CarDecisionSaveStatus? saveStatus,
    bool? reasonRequired,
    String? Function()? errorMessage,
  }) =>
      CarListingReviewState(
        status: status ?? this.status,
        details: details ?? this.details,
        selected: selected ?? this.selected,
        notes: notes ?? this.notes,
        saveStatus: saveStatus ?? this.saveStatus,
        reasonRequired: reasonRequired ?? this.reasonRequired,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        details,
        selected,
        notes,
        saveStatus,
        reasonRequired,
        errorMessage,
      ];
}
