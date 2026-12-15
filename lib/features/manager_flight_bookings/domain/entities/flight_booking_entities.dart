import 'package:equatable/equatable.dart';

enum FlightBookingStatus { confirmed, pending, cancelled, expired }

enum PassengerType { adult, child, infant }

/// One row of the "Active Flight Bookings Log".
class FlightBookingEntity extends Equatable {
  const FlightBookingEntity({
    required this.id,
    required this.pnr,
    required this.customerName,
    required this.customerEmail,
    required this.flightNumber,
    required this.origin,
    required this.destination,
    required this.paymentStatus,
    required this.totalAmount,
    required this.currency,
    required this.status,
    this.eTicketNumber,
  });

  final String id;

  /// Booking reference, e.g. "SBT7QK".
  final String pnr;
  final String customerName;
  final String customerEmail;

  /// `null` until the airline issues the ticket.
  final String? eTicketNumber;
  final String flightNumber;

  /// IATA codes, e.g. "AUH".
  final String origin;
  final String destination;

  /// As the payment provider reports it, e.g. "PAID", "FAILED".
  final String paymentStatus;
  final num totalAmount;
  final String currency;
  final FlightBookingStatus status;

  @override
  List<Object?> get props => <Object?>[
        id,
        pnr,
        customerName,
        customerEmail,
        eTicketNumber,
        flightNumber,
        origin,
        destination,
        paymentStatus,
        totalAmount,
        currency,
        status,
      ];
}

class FlightBookingsOverviewEntity extends Equatable {
  const FlightBookingsOverviewEntity({
    required this.totalBookings,
    required this.issuedTickets,
    required this.revenue,
    required this.revenueCurrency,
    required this.cancellations,
    required this.activeMarkups,
    required this.bookings,
  });

  final int totalBookings;
  final int issuedTickets;
  final num revenue;
  final String revenueCurrency;
  final int cancellations;
  final int activeMarkups;
  final List<FlightBookingEntity> bookings;

  @override
  List<Object?> get props => <Object?>[
        totalBookings,
        issuedTickets,
        revenue,
        revenueCurrency,
        cancellations,
        activeMarkups,
        bookings,
      ];
}

class FlightAirportEntity extends Equatable {
  const FlightAirportEntity({
    required this.code,
    required this.name,
    required this.city,
  });

  final String code;
  final String name;
  final String city;

  @override
  List<Object?> get props => <Object?>[code, name, city];
}

class FlightPassengerEntity extends Equatable {
  const FlightPassengerEntity({
    required this.type,
    required this.title,
    required this.fullName,
    required this.nationality,
    required this.passportNumber,
    required this.email,
    required this.phone,
    this.dateOfBirth,
    this.eTicketNumber,
  });

  final PassengerType type;

  /// e.g. "Mr".
  final String title;
  final String fullName;
  final DateTime? dateOfBirth;

  /// ISO country code, e.g. "TZ".
  final String nationality;
  final String passportNumber;
  final String email;
  final String phone;
  final String? eTicketNumber;

  @override
  List<Object?> get props => <Object?>[
        type,
        title,
        fullName,
        dateOfBirth,
        nationality,
        passportNumber,
        email,
        phone,
        eTicketNumber,
      ];
}

/// Everything "Journey & Passenger Details" shows.
///
/// Departure and arrival are the airports' local times.
class FlightBookingDetailsEntity extends Equatable {
  const FlightBookingDetailsEntity({
    required this.id,
    required this.pnr,
    required this.ticketId,
    required this.status,
    required this.airlineName,
    required this.airlineCode,
    required this.cabinClass,
    required this.departureAt,
    required this.arrivalAt,
    required this.origin,
    required this.destination,
    required this.durationMinutes,
    required this.stops,
    required this.aircraft,
    required this.flightNumber,
    required this.cabinBaggage,
    required this.checkedBaggage,
    required this.flightChangePolicy,
    required this.orderChangePolicy,
    required this.orderRefundPolicy,
    required this.passengers,
    required this.baseFare,
    required this.taxesAndFees,
    required this.totalPaid,
    required this.currency,
  });

  final String id;
  final String pnr;
  final String ticketId;
  final FlightBookingStatus status;
  final String airlineName;

  /// IATA airline code, e.g. "ZZ".
  final String airlineCode;

  /// e.g. "ECONOMY".
  final String cabinClass;
  final DateTime departureAt;
  final DateTime arrivalAt;
  final FlightAirportEntity origin;
  final FlightAirportEntity destination;
  final int durationMinutes;
  final int stops;
  final String aircraft;
  final String flightNumber;
  final String cabinBaggage;
  final String checkedBaggage;
  final String flightChangePolicy;
  final String orderChangePolicy;
  final String orderRefundPolicy;
  final List<FlightPassengerEntity> passengers;
  final num baseFare;
  final num taxesAndFees;
  final num totalPaid;
  final String currency;

  @override
  List<Object?> get props => <Object?>[
        id,
        pnr,
        ticketId,
        status,
        airlineName,
        airlineCode,
        cabinClass,
        departureAt,
        arrivalAt,
        origin,
        destination,
        durationMinutes,
        stops,
        aircraft,
        flightNumber,
        cabinBaggage,
        checkedBaggage,
        flightChangePolicy,
        orderChangePolicy,
        orderRefundPolicy,
        passengers,
        baseFare,
        taxesAndFees,
        totalPaid,
        currency,
      ];
}
