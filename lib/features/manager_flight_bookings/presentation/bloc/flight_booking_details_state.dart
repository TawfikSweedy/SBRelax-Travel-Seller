import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

enum FlightDetailsLoadStatus { initial, loading, loaded, failure }

class FlightBookingDetailsState extends Equatable {
  const FlightBookingDetailsState({
    this.status = FlightDetailsLoadStatus.initial,
    this.details,
    this.errorMessage,
  });

  final FlightDetailsLoadStatus status;
  final FlightBookingDetailsEntity? details;
  final String? errorMessage;

  @override
  List<Object?> get props => <Object?>[status, details, errorMessage];
}
