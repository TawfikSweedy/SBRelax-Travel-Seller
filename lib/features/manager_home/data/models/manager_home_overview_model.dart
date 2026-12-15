import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';

class ManagerHomeOverviewModel extends ManagerHomeOverviewEntity {
  const ManagerHomeOverviewModel({
    required super.adminName,
    required super.pendingEVisas,
    required super.pendingCompanySetups,
    required super.todayProfitUsd,
    required super.monthProfitUsd,
    required super.totalSalesUsd,
    required super.flightApiLabel,
    required super.isFlightApiActive,
    required List<FlightBookingSummaryModel> super.recentFlightBookings,
  });

  factory ManagerHomeOverviewModel.fromJson(Map<String, dynamic> json) {
    final bookings = json['recent_flight_bookings'];
    return ManagerHomeOverviewModel(
      adminName: json['admin_name'] as String? ?? '',
      pendingEVisas: (json['pending_e_visas'] as num?)?.toInt() ?? 0,
      pendingCompanySetups:
          (json['pending_company_setups'] as num?)?.toInt() ?? 0,
      todayProfitUsd: (json['today_profit_usd'] as num?)?.toDouble() ?? 0,
      monthProfitUsd: (json['month_profit_usd'] as num?)?.toDouble() ?? 0,
      totalSalesUsd: (json['total_sales_usd'] as num?)?.toDouble() ?? 0,
      flightApiLabel: json['flight_api_label'] as String? ?? '',
      isFlightApiActive: json['flight_api_active'] as bool? ?? false,
      recentFlightBookings: bookings is List
          ? bookings
              .whereType<Map<String, dynamic>>()
              .map(FlightBookingSummaryModel.fromJson)
              .toList()
          : const <FlightBookingSummaryModel>[],
    );
  }
}

class FlightBookingSummaryModel extends FlightBookingSummaryEntity {
  const FlightBookingSummaryModel({
    required super.reference,
    required super.passengerName,
    required super.flightNumber,
    required super.origin,
    required super.destination,
    required super.amountUsd,
    required super.status,
  });

  factory FlightBookingSummaryModel.fromJson(Map<String, dynamic> json) {
    return FlightBookingSummaryModel(
      reference: json['reference'] as String? ?? '',
      passengerName: json['passenger_name'] as String? ?? '',
      flightNumber: json['flight_number'] as String? ?? '',
      origin: json['origin'] as String? ?? '',
      destination: json['destination'] as String? ?? '',
      amountUsd: (json['amount_usd'] as num?)?.toDouble() ?? 0,
      status: _statusFrom(json['status'] as String?),
    );
  }

  static FlightBookingStatus _statusFrom(String? value) =>
      switch (value?.toLowerCase()) {
        'confirmed' => FlightBookingStatus.confirmed,
        'expired' => FlightBookingStatus.expired,
        _ => FlightBookingStatus.pending,
      };
}
