import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/data/models/manager_home_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';

void main() {
  test('parses the overview and booking statuses', () {
    final model = ManagerHomeOverviewModel.fromJson(const <String, dynamic>{
      'admin_name': 'Sara',
      'pending_e_visas': 3,
      'pending_company_setups': 4,
      'today_profit_usd': 12.5,
      'month_profit_usd': 100,
      'total_sales_usd': 999.99,
      'flight_api_label': 'Duffel Live',
      'flight_api_active': true,
      'recent_flight_bookings': <Map<String, dynamic>>[
        <String, dynamic>{'reference': 'A', 'status': 'CONFIRMED'},
        <String, dynamic>{'reference': 'B', 'status': 'expired'},
        <String, dynamic>{'reference': 'C', 'status': 'something'},
      ],
    });

    expect(model.totalPending, 7);
    expect(model.monthProfitUsd, 100);
    expect(
      model.recentFlightBookings.map((b) => b.status),
      <FlightBookingStatus>[
        FlightBookingStatus.confirmed,
        FlightBookingStatus.expired,
        FlightBookingStatus.pending,
      ],
    );
  });

  test('empty json falls back to safe defaults', () {
    final model = ManagerHomeOverviewModel.fromJson(const <String, dynamic>{});
    expect(model.totalPending, 0);
    expect(model.recentFlightBookings, isEmpty);
  });
}
