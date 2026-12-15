import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

sealed class CarListingReviewEvent extends Equatable {
  const CarListingReviewEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadCarListingReview extends CarListingReviewEvent {
  const LoadCarListingReview(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}

final class CarStatusSelected extends CarListingReviewEvent {
  const CarStatusSelected(this.status);

  final CarListingStatus status;

  @override
  List<Object?> get props => <Object?>[status];
}

final class CarNotesChanged extends CarListingReviewEvent {
  const CarNotesChanged(this.notes);

  final String notes;

  @override
  List<Object?> get props => <Object?>[notes];
}

final class CarDecisionSaved extends CarListingReviewEvent {
  const CarDecisionSaved();
}
