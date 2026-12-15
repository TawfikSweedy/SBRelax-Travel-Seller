import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

List<Map<String, dynamic>> _maps(dynamic value) => value is List
    ? value.whereType<Map<String, dynamic>>().toList()
    : const <Map<String, dynamic>>[];

Map<String, dynamic> _map(dynamic value) =>
    value is Map<String, dynamic> ? value : const <String, dynamic>{};

String _string(dynamic value) => value == null ? '' : '$value';

String? _stringOrNull(dynamic value) {
  final text = value?.toString().trim() ?? '';
  return text.isEmpty ? null : text;
}

num _num(dynamic value) => value is num ? value : num.tryParse('$value') ?? 0;

DateTime? _dateOrNull(dynamic value) =>
    value is String ? DateTime.tryParse(value) : null;

FlightBookingStatus flightStatusFromJson(String? value) =>
    switch (value?.toLowerCase()) {
      'confirmed' => FlightBookingStatus.confirmed,
      'cancelled' || 'canceled' => FlightBookingStatus.cancelled,
      'expired' => FlightBookingStatus.expired,
      _ => FlightBookingStatus.pending,
    };

PassengerType passengerTypeFromJson(String? value) =>
    switch (value?.toLowerCase()) {
      'child' => PassengerType.child,
      'infant' || 'infant_without_seat' => PassengerType.infant,
      _ => PassengerType.adult,
    };

class FlightBookingModel extends FlightBookingEntity {
  const FlightBookingModel({
    required super.id,
    required super.pnr,
    required super.customerName,
    required super.customerEmail,
    required super.flightNumber,
    required super.origin,
    required super.destination,
    required super.paymentStatus,
    required super.totalAmount,
    required super.currency,
    required super.status,
    super.eTicketNumber,
  });

  factory FlightBookingModel.fromJson(Map<String, dynamic> json) =>
      FlightBookingModel(
        id: _string(json['id']),
        pnr: _string(json['pnr']),
        customerName: _string(json['customer_name']),
        customerEmail: _string(json['customer_email']),
        eTicketNumber: _stringOrNull(json['e_ticket_number']),
        flightNumber: _string(json['flight_number']),
        origin: _string(json['origin']),
        destination: _string(json['destination']),
        paymentStatus: _string(json['payment_status']).toUpperCase(),
        totalAmount: _num(json['total_amount']),
        currency: _string(json['currency'] ?? 'USD'),
        status: flightStatusFromJson(json['status'] as String?),
      );
}

class FlightBookingsOverviewModel extends FlightBookingsOverviewEntity {
  const FlightBookingsOverviewModel({
    required super.totalBookings,
    required super.issuedTickets,
    required super.revenue,
    required super.revenueCurrency,
    required super.cancellations,
    required super.activeMarkups,
    required List<FlightBookingModel> super.bookings,
  });

  /// Missing counts fall back to what the listed bookings show.
  factory FlightBookingsOverviewModel.fromJson(Map<String, dynamic> json) {
    final bookings =
        _maps(json['bookings']).map(FlightBookingModel.fromJson).toList();
    int count(String key, int fallback) =>
        (json[key] as num?)?.toInt() ?? fallback;
    return FlightBookingsOverviewModel(
      totalBookings: count('total_bookings', bookings.length),
      issuedTickets: count(
        'issued_tickets',
        bookings.where((b) => b.eTicketNumber != null).length,
      ),
      revenue: _num(json['revenue']),
      revenueCurrency: _string(json['revenue_currency'] ?? 'USD'),
      cancellations: count(
        'cancellations',
        bookings.where((b) => b.status == FlightBookingStatus.cancelled).length,
      ),
      activeMarkups: count('active_markups', 0),
      bookings: bookings,
    );
  }
}

class FlightAirportModel extends FlightAirportEntity {
  const FlightAirportModel({
    required super.code,
    required super.name,
    required super.city,
  });

  factory FlightAirportModel.fromJson(Map<String, dynamic> json) =>
      FlightAirportModel(
        code: _string(json['code']),
        name: _string(json['name']),
        city: _string(json['city']),
      );
}

class FlightPassengerModel extends FlightPassengerEntity {
  const FlightPassengerModel({
    required super.type,
    required super.title,
    required super.fullName,
    required super.nationality,
    required super.passportNumber,
    required super.email,
    required super.phone,
    super.dateOfBirth,
    super.eTicketNumber,
  });

  factory FlightPassengerModel.fromJson(Map<String, dynamic> json) =>
      FlightPassengerModel(
        type: passengerTypeFromJson(json['type'] as String?),
        title: _string(json['title']),
        fullName: _string(json['full_name']),
        dateOfBirth: _dateOrNull(json['date_of_birth']),
        nationality: _string(json['nationality']),
        passportNumber: _string(json['passport_number']),
        email: _string(json['email']),
        phone: _string(json['phone']),
        eTicketNumber: _stringOrNull(json['e_ticket_number']),
      );
}

class FlightBookingDetailsModel extends FlightBookingDetailsEntity {
  const FlightBookingDetailsModel({
    required super.id,
    required super.pnr,
    required super.ticketId,
    required super.status,
    required super.airlineName,
    required super.airlineCode,
    required super.cabinClass,
    required super.departureAt,
    required super.arrivalAt,
    required FlightAirportModel super.origin,
    required FlightAirportModel super.destination,
    required super.durationMinutes,
    required super.stops,
    required super.aircraft,
    required super.flightNumber,
    required super.cabinBaggage,
    required super.checkedBaggage,
    required super.flightChangePolicy,
    required super.orderChangePolicy,
    required super.orderRefundPolicy,
    required List<FlightPassengerModel> super.passengers,
    required super.baseFare,
    required super.taxesAndFees,
    required super.totalPaid,
    required super.currency,
  });

  factory FlightBookingDetailsModel.fromJson(Map<String, dynamic> json) {
    final departure = _dateOrNull(json['departure_at']) ??
        DateTime.fromMillisecondsSinceEpoch(0);
    final arrival = _dateOrNull(json['arrival_at']) ?? departure;
    final policies = _map(json['policies']);
    return FlightBookingDetailsModel(
      id: _string(json['id']),
      pnr: _string(json['pnr']),
      ticketId: _string(json['ticket_id']),
      status: flightStatusFromJson(json['status'] as String?),
      airlineName: _string(json['airline_name']),
      airlineCode: _string(json['airline_code']),
      cabinClass: _string(json['cabin_class']).toUpperCase(),
      departureAt: departure,
      arrivalAt: arrival,
      origin: FlightAirportModel.fromJson(_map(json['origin'])),
      destination: FlightAirportModel.fromJson(_map(json['destination'])),
      durationMinutes: (json['duration_minutes'] as num?)?.toInt() ??
          arrival.difference(departure).inMinutes,
      stops: (json['stops'] as num?)?.toInt() ?? 0,
      aircraft: _string(json['aircraft']),
      flightNumber: _string(json['flight_number']),
      cabinBaggage: _string(json['cabin_baggage']),
      checkedBaggage: _string(json['checked_baggage']),
      flightChangePolicy: _string(policies['flight_change']),
      orderChangePolicy: _string(policies['order_change']),
      orderRefundPolicy: _string(policies['order_refund']),
      passengers:
          _maps(json['passengers']).map(FlightPassengerModel.fromJson).toList(),
      baseFare: _num(json['base_fare']),
      taxesAndFees: _num(json['taxes_and_fees']),
      totalPaid: _num(json['total_paid']),
      currency: _string(json['currency'] ?? 'USD'),
    );
  }
}
