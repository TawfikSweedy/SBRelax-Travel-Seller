import 'package:equatable/equatable.dart';

sealed class FlightBookingDetailsEvent extends Equatable {
  const FlightBookingDetailsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadFlightBookingDetails extends FlightBookingDetailsEvent {
  const LoadFlightBookingDetails(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}
