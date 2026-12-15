import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

sealed class EVisaReviewEvent extends Equatable {
  const EVisaReviewEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadEVisaReview extends EVisaReviewEvent {
  const LoadEVisaReview(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}

final class ReviewStatusSelected extends EVisaReviewEvent {
  const ReviewStatusSelected(this.status);

  final ApprovalStatus status;

  @override
  List<Object?> get props => <Object?>[status];
}

final class ReviewNotesChanged extends EVisaReviewEvent {
  const ReviewNotesChanged(this.notes);

  final String notes;

  @override
  List<Object?> get props => <Object?>[notes];
}

final class ReviewDecisionSubmitted extends EVisaReviewEvent {
  const ReviewDecisionSubmitted();
}
