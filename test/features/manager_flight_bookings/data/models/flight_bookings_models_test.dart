import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/data/models/flight_bookings_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

void main() {
  test('statuses and passenger types parse leniently', () {
    expect(flightStatusFromJson('CONFIRMED'), FlightBookingStatus.confirmed);
    expect(flightStatusFromJson('canceled'), FlightBookingStatus.cancelled);
    expect(flightStatusFromJson('expired'), FlightBookingStatus.expired);
    expect(flightStatusFromJson(null), FlightBookingStatus.pending);
    expect(passengerTypeFromJson('infant_without_seat'), PassengerType.infant);
    expect(passengerTypeFromJson('child'), PassengerType.child);
    expect(passengerTypeFromJson(null), PassengerType.adult);
  });

  test('missing counts fall back to the listed bookings', () {
    final o = FlightBookingsOverviewModel.fromJson(const <String, dynamic>{
      'revenue': '916.81',
      'bookings': <dynamic>[
        <String, dynamic>{
          'id': 1,
          'pnr': 'A',
          'e_ticket_number': '176-1',
          'status': 'confirmed',
          'payment_status': 'paid',
        },
        <String, dynamic>{'id': 2, 'pnr': 'B', 'e_ticket_number': ' '},
        <String, dynamic>{'id': 3, 'pnr': 'C', 'status': 'cancelled'},
      ],
    });
    expect(o.totalBookings, 3);
    expect(o.issuedTickets, 1);
    expect(o.cancellations, 1);
    expect(o.activeMarkups, 0);
    expect(o.revenue, 916.81);
    expect(o.revenueCurrency, 'USD');
    expect(o.bookings.first.id, '1');
    expect(o.bookings.first.paymentStatus, 'PAID');
    expect(o.bookings[1].eTicketNumber, isNull);
  });

  test('details parse airports, policies and passengers', () {
    final d = FlightBookingDetailsModel.fromJson(const <String, dynamic>{
      'id': 'fb-1',
      'cabin_class': 'economy',
      'departure_at': '2026-12-18T16:15:00',
      'arrival_at': '2026-12-18T19:00:00',
      'origin': <String, dynamic>{'code': 'AUH', 'city': 'Abu Dhabi'},
      'policies': <String, dynamic>{'order_refund': 'Non-refundable'},
      'passengers': <dynamic>[
        <String, dynamic>{
          'type': 'adult',
          'full_name': 'Ali Nasser',
          'date_of_birth': '1990-04-12',
        },
      ],
      'total_paid': 137.63,
    });
    expect(d.cabinClass, 'ECONOMY');
    expect(d.durationMinutes, 165);
    expect(d.origin.code, 'AUH');
    expect(d.destination.code, '');
    expect(d.orderRefundPolicy, 'Non-refundable');
    expect(d.flightChangePolicy, '');
    expect(d.passengers.single.dateOfBirth, DateTime(1990, 4, 12));
    expect(d.totalPaid, 137.63);
  });
}
