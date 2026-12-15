import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';

enum HotelReviewLoadStatus { initial, loading, loaded, failure }

class HotelListingReviewState extends Equatable {
  const HotelListingReviewState({
    this.status = HotelReviewLoadStatus.initial,
    this.details,
    this.selected,
    this.notes = '',
    this.submitStatus = ReviewSubmitStatus.idle,
    this.errorMessage,
  });

  final HotelReviewLoadStatus status;
  final HotelListingDetailsEntity? details;
  final HotelDecision? selected;
  final String notes;
  final ReviewSubmitStatus submitStatus;
  final String? errorMessage;

  bool get isSubmitting => submitStatus == ReviewSubmitStatus.submitting;

  HotelListingReviewState copyWith({
    HotelReviewLoadStatus? status,
    HotelListingDetailsEntity? details,
    HotelDecision? Function()? selected,
    String? notes,
    ReviewSubmitStatus? submitStatus,
    String? errorMessage,
  }) =>
      HotelListingReviewState(
        status: status ?? this.status,
        details: details ?? this.details,
        selected: selected != null ? selected() : this.selected,
        notes: notes ?? this.notes,
        submitStatus: submitStatus ?? this.submitStatus,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props =>
      <Object?>[status, details, selected, notes, submitStatus, errorMessage];
}
