import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

enum FlightBookingsLoadStatus { initial, loading, loaded, failure }

class FlightBookingsState extends Equatable {
  const FlightBookingsState({
    this.status = FlightBookingsLoadStatus.initial,
    this.overview,
    this.filter,
    this.errorMessage,
  });

  final FlightBookingsLoadStatus status;
  final FlightBookingsOverviewEntity? overview;
  final FlightBookingStatus? filter;
  final String? errorMessage;

  /// Bookings matching the status chip.
  List<FlightBookingEntity> get visibleBookings => <FlightBookingEntity>[
        for (final booking
            in overview?.bookings ?? const <FlightBookingEntity>[])
          if (filter == null || booking.status == filter) booking,
      ];

  FlightBookingsState copyWith({
    FlightBookingsLoadStatus? status,
    FlightBookingsOverviewEntity? overview,
    FlightBookingStatus? Function()? filter,
    String? Function()? errorMessage,
  }) =>
      FlightBookingsState(
        status: status ?? this.status,
        overview: overview ?? this.overview,
        filter: filter != null ? filter() : this.filter,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[status, overview, filter, errorMessage];
}
