import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

String _orDash(String value) => value.trim().isEmpty ? '—' : value;

/// Wraps [value] so it reads left-to-right inside translated text.
String _ltr(String value) => '\u2066$value\u2069';

/// "Airport name (CODE), City".
String _airportLine(FlightAirportEntity airport) => <String>[
      if (airport.name.isNotEmpty)
        '${airport.name} (${airport.code})'
      else
        airport.code,
      if (airport.city.isNotEmpty) airport.city,
    ].join(', ');

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) =>
      const Divider(height: 1, thickness: 1, color: AppColors.border);
}

/// Small gray caption over a black body line.
class _CaptionedText extends StatelessWidget {
  const _CaptionedText({required this.caption, required this.text});

  final String caption;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          caption,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 3.h),
        // Airline text arrives untranslated, so it keeps its own direction.
        SizedBox(
          width: double.infinity,
          child: Text(
            text,
            textDirection: Bidi.detectRtlDirectionality(text)
                ? TextDirection.rtl
                : TextDirection.ltr,
            textAlign: Directionality.of(context) == TextDirection.rtl
                ? TextAlign.right
                : TextAlign.left,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textPrimary,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

/// Airline code tile, airline name with PNR and ticket id, and status.
class FlightAirlineHeader extends StatelessWidget {
  const FlightAirlineHeader({required this.details, super.key});

  final FlightBookingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final d = details;

    return Container(
      padding: EdgeInsetsDirectional.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 44.w,
            height: 44.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.moduleNavy,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              d.airlineCode,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.secondary,
                height: 1.2,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  d.airlineName,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.l10n.pnrTicketLine(_ltr(d.pnr), _ltr(d.ticketId)),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          FlightStatusBadge(status: d.status, showDot: false),
        ],
      ),
    );
  }
}

class FlightJourneySection extends StatelessWidget {
  const FlightJourneySection({required this.details, super.key});

  final FlightBookingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = details;
    final duration = formatFlightDuration(l10n, d.durationMinutes);
    final gray = TextStyle(
      fontSize: 12.sp,
      color: AppColors.textSecondary,
      height: 1.2,
    );

    return SectionCard(
      title: l10n.journeyDetailsTitle,
      children: <Widget>[
        Text(
          <String>[d.cabinClass, d.airlineName]
              .where((part) => part.isNotEmpty)
              .join(' · '),
          style: gray.copyWith(fontWeight: FontWeight.w600),
        ),
        Row(
          children: <Widget>[
            _TimeAndCode(
              time: formatFlightTime(context, d.departureAt),
              code: d.origin.code,
              alignment: CrossAxisAlignment.start,
            ),
            Expanded(
              child: Column(
                children: <Widget>[
                  Text(duration, style: gray.copyWith(fontSize: 11.sp)),
                  SizedBox(height: 2.h),
                  const SvgIcon(
                    AssetPaths.managerPlaneIcon,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    d.stops == 0 ? l10n.nonStopLabel : l10n.stopsCount(d.stops),
                    style: gray.copyWith(fontSize: 11.sp),
                  ),
                ],
              ),
            ),
            _TimeAndCode(
              time: formatFlightTime(context, d.arrivalAt),
              code: d.destination.code,
              alignment: CrossAxisAlignment.end,
            ),
          ],
        ),
        _CaptionedText(
          caption: formatFlightDateTime(context, d.departureAt),
          text: l10n.departFromAirport(_airportLine(d.origin)),
        ),
        Text(l10n.flightDurationLine(duration), style: gray),
        _CaptionedText(
          caption: formatFlightDateTime(context, d.arrivalAt),
          text: l10n.arriveAtAirport(_airportLine(d.destination)),
        ),
        const _Divider(),
        LabelValueRow(label: l10n.aircraftLabel, value: _orDash(d.aircraft)),
        LabelValueRow(
          label: l10n.flightNumberLabel,
          value: _orDash(d.flightNumber),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.cabinBaggageLabel,
          value: _orDash(d.cabinBaggage),
        ),
        LabelValueRow(
          label: l10n.checkedBaggageLabel,
          value: _orDash(d.checkedBaggage),
        ),
      ],
    );
  }
}

class _TimeAndCode extends StatelessWidget {
  const _TimeAndCode({
    required this.time,
    required this.code,
    required this.alignment,
  });

  final String time;
  final String code;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: <Widget>[
        Text(
          time,
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          code,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

/// Fare rules; hidden when the airline sent none.
class FlightPoliciesSection extends StatelessWidget {
  const FlightPoliciesSection({required this.details, super.key});

  final FlightBookingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final policies = <(String, String)>[
      (l10n.flightChangePolicyLabel, details.flightChangePolicy),
      (l10n.orderChangePolicyLabel, details.orderChangePolicy),
      (l10n.orderRefundPolicyLabel, details.orderRefundPolicy),
    ].where((p) => p.$2.trim().isNotEmpty).toList();
    if (policies.isEmpty) return const SizedBox.shrink();

    return SectionCard(
      title: l10n.policiesConditionsTitle,
      children: <Widget>[
        for (final (caption, text) in policies)
          _CaptionedText(caption: caption, text: text),
      ],
    );
  }
}

class FlightPassengersSection extends StatelessWidget {
  const FlightPassengersSection({required this.passengers, super.key});

  final List<FlightPassengerEntity> passengers;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final counters = <PassengerType, int>{};

    return SectionCard(
      title: l10n.passengersTitle,
      children: <Widget>[
        for (final (i, p) in passengers.indexed) ...<Widget>[
          if (i > 0) const _Divider(),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  passengerLabel(
                    l10n,
                    p.type,
                    counters.update(p.type, (n) => n + 1, ifAbsent: () => 1),
                  ),
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
              ),
              if (p.eTicketNumber != null)
                Text(
                  l10n.eTicketValue(_ltr(p.eTicketNumber!)),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
            ],
          ),
          LabelValueRow(
            label: l10n.nameLabel,
            value: _orDash(
              <String>[p.title, p.fullName]
                  .where((s) => s.isNotEmpty)
                  .join(' '),
            ),
          ),
          LabelValueRow(
            label: l10n.dateOfBirthLabel,
            value: formatBirthDate(p.dateOfBirth),
            forceLtrValue: true,
          ),
          LabelValueRow(
            label: l10n.nationalityPassportLabel,
            value: _orDash(
              <String>[p.nationality, p.passportNumber]
                  .where((s) => s.isNotEmpty)
                  .join(' · '),
            ),
            forceLtrValue: true,
          ),
          LabelValueRow(
            label: l10n.eMailLabel,
            value: _orDash(p.email),
            forceLtrValue: true,
          ),
          LabelValueRow(
            label: l10n.contactNumberLabel,
            value: _orDash(p.phone),
            forceLtrValue: true,
          ),
        ],
      ],
    );
  }
}

/// Fare breakdown and the total the customer paid.
class FlightFareSection extends StatelessWidget {
  const FlightFareSection({required this.details, super.key});

  final FlightBookingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = details;
    final header = TextStyle(
      fontSize: 11.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.textSecondary,
      height: 1.2,
    );

    return SectionCard(
      title: l10n.flightInformationTitle,
      children: <Widget>[
        Text(
          l10n.flightSummaryLine(
            d.airlineName,
            d.origin.code,
            d.destination.code,
            formatFlightDate(context, d.departureAt),
            formatFlightTime(context, d.departureAt),
          ),
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textDark,
            height: 1.4,
          ),
        ),
        Row(
          children: <Widget>[
            Expanded(child: Text(l10n.fareDescriptionHeader, style: header)),
            Text(l10n.priceCurrencyHeader(d.currency), style: header),
          ],
        ),
        LabelValueRow(
          label: l10n.baseFareLabel,
          value: formatFare(d.baseFare, d.currency),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.fareTaxesGdsFeesLabel,
          value: formatFare(d.taxesAndFees, d.currency),
          forceLtrValue: true,
        ),
        const _Divider(),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.totalPaidLabel(d.currency),
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
            ),
            Text(
              formatFare(d.totalPaid, d.currency),
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.submitted,
                height: 1.2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
