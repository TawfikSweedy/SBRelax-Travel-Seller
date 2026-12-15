import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_stacked_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// One booking in the log, opening its journey & passenger details.
class FlightBookingCard extends StatelessWidget {
  const FlightBookingCard({
    required this.booking,
    required this.onViewDetails,
    super.key,
  });

  final FlightBookingEntity booking;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final b = booking;

    return ReviewCard(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 40.w,
              height: 40.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.moduleNavy,
                borderRadius: BorderRadius.circular(8.89.r),
              ),
              child: const SvgIcon(
                AssetPaths.managerPlaneIcon,
                size: 20,
                color: AppColors.secondary,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                b.pnr,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                  height: 1.2,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            FlightStatusBadge(status: b.status),
          ],
        ),
        LabelStackedValueRow(
          label: l10n.customerLabel,
          value: b.customerName,
          subValue: b.customerEmail,
        ),
        LabelValueRow(
          label: l10n.eTicketNumberLabel,
          value: b.eTicketNumber ?? l10n.notIssuedValue,
          forceLtrValue: b.eTicketNumber != null,
        ),
        LabelValueRow(
          label: l10n.flightAndRouteLabel,
          value: formatFlightRoute(b.flightNumber, b.origin, b.destination),
          forceLtrValue: true,
        ),
        LabelValueRow(label: l10n.paymentStatusLabel, value: b.paymentStatus),
        LabelValueRow(
          label: l10n.priceLabel,
          value: formatCodeAmount(b.totalAmount, b.currency),
          forceLtrValue: true,
        ),
        ReviewCardMainButton(
          label: l10n.viewJourneyDetailsButton,
          outlined: true,
          onPressed: onViewDetails,
        ),
      ],
    );
  }
}
