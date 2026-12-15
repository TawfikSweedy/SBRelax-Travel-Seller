import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/repositories/flight_bookings_repository.dart';

class GetFlightBookingsUseCase {
  const GetFlightBookingsUseCase(this.repository);

  final FlightBookingsRepository repository;

  Future<Result<FlightBookingsOverviewEntity>> call() =>
      repository.getFlightBookings();
}

class GetFlightBookingUseCase {
  const GetFlightBookingUseCase(this.repository);

  final FlightBookingsRepository repository;

  Future<Result<FlightBookingDetailsEntity>> call(String id) =>
      repository.getFlightBooking(id);
}
