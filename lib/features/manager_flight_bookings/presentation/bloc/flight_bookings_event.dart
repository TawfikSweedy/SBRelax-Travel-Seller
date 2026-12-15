import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

sealed class FlightBookingsEvent extends Equatable {
  const FlightBookingsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadFlightBookings extends FlightBookingsEvent {
  const LoadFlightBookings();
}

/// Reloads without hiding the current log, e.g. on pull-to-refresh.
final class RefreshFlightBookings extends FlightBookingsEvent {
  const RefreshFlightBookings();
}

/// `null` shows every status.
final class FlightBookingsFilterChanged extends FlightBookingsEvent {
  const FlightBookingsFilterChanged(this.status);

  final FlightBookingStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}
