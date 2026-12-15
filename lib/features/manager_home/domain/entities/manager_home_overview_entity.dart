import 'package:equatable/equatable.dart';

class ManagerHomeOverviewEntity extends Equatable {
  const ManagerHomeOverviewEntity({
    required this.adminName,
    required this.pendingEVisas,
    required this.pendingCompanySetups,
    required this.todayProfitUsd,
    required this.monthProfitUsd,
    required this.totalSalesUsd,
    required this.flightApiLabel,
    required this.isFlightApiActive,
    required this.recentFlightBookings,
  });

  final String adminName;
  final int pendingEVisas;
  final int pendingCompanySetups;
  final double todayProfitUsd;
  final double monthProfitUsd;
  final double totalSalesUsd;

  /// Flight provider environment, e.g. "Duffel Sandbox".
  final String flightApiLabel;
  final bool isFlightApiActive;
  final List<FlightBookingSummaryEntity> recentFlightBookings;

  int get totalPending => pendingEVisas + pendingCompanySetups;

  @override
  List<Object?> get props => <Object?>[
        adminName,
        pendingEVisas,
        pendingCompanySetups,
        todayProfitUsd,
        monthProfitUsd,
        totalSalesUsd,
        flightApiLabel,
        isFlightApiActive,
        recentFlightBookings,
      ];
}

enum FlightBookingStatus { confirmed, pending, expired }

class FlightBookingSummaryEntity extends Equatable {
  const FlightBookingSummaryEntity({
    required this.reference,
    required this.passengerName,
    required this.flightNumber,
    required this.origin,
    required this.destination,
    required this.amountUsd,
    required this.status,
  });

  final String reference;
  final String passengerName;
  final String flightNumber;
  final String origin;
  final String destination;
  final double amountUsd;
  final FlightBookingStatus status;

  @override
  List<Object?> get props => <Object?>[
        reference,
        passengerName,
        flightNumber,
        origin,
        destination,
        amountUsd,
        status,
      ];
}
