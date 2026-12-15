import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';

String _locale(BuildContext context) =>
    Localizations.localeOf(context).toLanguageTag();

/// "USD 137.63".
String formatCodeAmount(num amount, String currency) =>
    '$currency ${NumberFormat('#,##0.00', 'en').format(amount)}';

/// "\$116.99".
String formatFare(num amount, String currency) =>
    NumberFormat.simpleCurrency(locale: 'en', name: currency).format(amount);

/// "ZZ-4029-XRFTOV (AUH→CAI)".
String formatFlightRoute(
  String flightNumber,
  String origin,
  String destination,
) =>
    '$flightNumber ($origin→$destination)';

/// "3h 45m".
String formatFlightDuration(AppLocalizations l10n, int minutes) =>
    l10n.durationHoursMinutes(minutes ~/ 60, minutes % 60);

/// "16:15".
String formatFlightTime(BuildContext context, DateTime time) =>
    DateFormat('HH:mm', _locale(context)).format(time);

/// "Fri, Dec 18, 2026".
String formatFlightDate(BuildContext context, DateTime time) =>
    DateFormat('EEE, MMM d, y', _locale(context)).format(time);

/// "Fri, Dec 18, 2026, 16:15".
String formatFlightDateTime(BuildContext context, DateTime time) =>
    '${formatFlightDate(context, time)}, ${formatFlightTime(context, time)}';

/// "1990-04-12"; "—" when unknown.
String formatBirthDate(DateTime? date) =>
    date == null ? '—' : DateFormat('yyyy-MM-dd', 'en').format(date);

String flightStatusLabel(AppLocalizations l10n, FlightBookingStatus status) =>
    switch (status) {
      FlightBookingStatus.confirmed => l10n.flightStatusConfirmed,
      FlightBookingStatus.pending => l10n.flightStatusPending,
      FlightBookingStatus.cancelled => l10n.flightStatusCancelled,
      FlightBookingStatus.expired => l10n.flightStatusExpired,
    };

String passengerLabel(AppLocalizations l10n, PassengerType type, int index) =>
    switch (type) {
      PassengerType.adult => l10n.passengerAdult(index),
      PassengerType.child => l10n.passengerChild(index),
      PassengerType.infant => l10n.passengerInfant(index),
    };

class FlightStatusBadge extends StatelessWidget {
  const FlightStatusBadge({
    required this.status,
    this.showDot = true,
    super.key,
  });

  final FlightBookingStatus status;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final (color, background) = switch (status) {
      FlightBookingStatus.confirmed => (
          AppColors.success,
          AppColors.successLight,
        ),
      FlightBookingStatus.pending => (
          AppColors.pending,
          AppColors.pendingLight
        ),
      FlightBookingStatus.cancelled => (AppColors.error, AppColors.errorLight),
      FlightBookingStatus.expired => (
          AppColors.textSecondary,
          AppColors.neutralBadge,
        ),
    };
    return DotBadge(
      label: flightStatusLabel(context.l10n, status),
      color: color,
      background: background,
      showDot: showDot,
    );
  }
}
