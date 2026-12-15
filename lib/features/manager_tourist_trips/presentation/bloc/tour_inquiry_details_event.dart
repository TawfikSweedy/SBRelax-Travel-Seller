import 'package:equatable/equatable.dart';

sealed class TourInquiryDetailsEvent extends Equatable {
  const TourInquiryDetailsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadTourInquiryDetails extends TourInquiryDetailsEvent {
  const LoadTourInquiryDetails(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}
