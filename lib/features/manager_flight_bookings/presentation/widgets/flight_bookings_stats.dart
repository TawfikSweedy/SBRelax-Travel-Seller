import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

class FlightBookingsStats extends StatelessWidget {
  const FlightBookingsStats({required this.overview, super.key});

  final FlightBookingsOverviewEntity overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final o = overview;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statTotalBookings,
            value: o.totalBookings,
            color: AppColors.secondary,
          ),
          end: StatCountTile(
            label: l10n.statIssuedTickets,
            value: o.issuedTickets,
            color: AppColors.success,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statFlightRevenue,
            value: 0,
            valueText: formatCodeAmount(o.revenue, o.revenueCurrency),
            color: AppColors.submitted,
          ),
          end: StatCountTile(
            label: l10n.statCancellations,
            value: o.cancellations,
            color: AppColors.error,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTile(
          label: l10n.statActiveMarkups,
          value: o.activeMarkups,
          color: AppColors.primary,
        ),
      ],
    );
  }
}
