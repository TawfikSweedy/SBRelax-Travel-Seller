import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';

enum TourInquiryDetailsStatus { initial, loading, loaded, failure }

class TourInquiryDetailsState extends Equatable {
  const TourInquiryDetailsState({
    this.status = TourInquiryDetailsStatus.initial,
    this.details,
    this.errorMessage,
  });

  final TourInquiryDetailsStatus status;
  final TourInquiryDetailsEntity? details;
  final String? errorMessage;

  @override
  List<Object?> get props => <Object?>[status, details, errorMessage];
}
