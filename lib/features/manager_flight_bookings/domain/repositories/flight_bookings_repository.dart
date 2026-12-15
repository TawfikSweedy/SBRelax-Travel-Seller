import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

abstract class FlightBookingsRepository {
  Future<Result<FlightBookingsOverviewEntity>> getFlightBookings();

  Future<Result<FlightBookingDetailsEntity>> getFlightBooking(String id);
}
