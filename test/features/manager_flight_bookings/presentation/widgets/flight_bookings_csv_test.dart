import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_bookings_csv.dart';

void main() {
  test('writes a header and one escaped row per booking', () {
    final csv = buildFlightBookingsCsv(const <FlightBookingEntity>[
      FlightBookingEntity(
        id: '1',
        pnr: 'SBT7QK',
        customerName: 'Nasser, Ali "Jr"',
        customerEmail: 'ali.n@mail.com',
        eTicketNumber: '176-2401188822',
        flightNumber: 'ZZ-4029',
        origin: 'AUH',
        destination: 'CAI',
        paymentStatus: 'PAID',
        totalAmount: 137.6,
        currency: 'USD',
        status: FlightBookingStatus.confirmed,
      ),
    ]);
    final lines = csv.split('\r\n');
    expect(lines.first, startsWith('PNR,Status,Customer,Email,E-Ticket'));
    expect(
      lines[1],
      <String>[
        'SBT7QK',
        'CONFIRMED',
        '"Nasser, Ali ""Jr"""',
        'ali.n@mail.com',
        '176-2401188822',
        'ZZ-4029',
        'AUH',
        'CAI',
        'PAID',
        '137.60',
        'USD',
      ].join(','),
    );
    expect(lines.last, isEmpty);
  });

  test('a missing e-ticket is an empty cell', () {
    final csv = buildFlightBookingsCsv(const <FlightBookingEntity>[
      FlightBookingEntity(
        id: '2',
        pnr: 'SBT2LM',
        customerName: 'Grace',
        customerEmail: 'g@mail.com',
        flightNumber: 'ZZ-1',
        origin: 'KGL',
        destination: 'MCT',
        paymentStatus: 'PENDING',
        totalAmount: 209.1,
        currency: 'USD',
        status: FlightBookingStatus.pending,
      ),
    ]);
    expect(csv.split('\r\n')[1], contains('g@mail.com,,ZZ-1'));
  });
}
