import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

sealed class HotelListingReviewEvent extends Equatable {
  const HotelListingReviewEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// [initialDecision] preselects an option, e.g. from a card's quick button.
final class LoadHotelListingReview extends HotelListingReviewEvent {
  const LoadHotelListingReview(this.id, {this.initialDecision});

  final String id;
  final HotelDecision? initialDecision;

  @override
  List<Object?> get props => <Object?>[id, initialDecision];
}

final class HotelDecisionSelected extends HotelListingReviewEvent {
  const HotelDecisionSelected(this.decision);

  final HotelDecision decision;

  @override
  List<Object?> get props => <Object?>[decision];
}

final class HotelNotesChanged extends HotelListingReviewEvent {
  const HotelNotesChanged(this.notes);

  final String notes;

  @override
  List<Object?> get props => <Object?>[notes];
}

final class HotelDecisionSubmitted extends HotelListingReviewEvent {
  const HotelDecisionSubmitted();
}
