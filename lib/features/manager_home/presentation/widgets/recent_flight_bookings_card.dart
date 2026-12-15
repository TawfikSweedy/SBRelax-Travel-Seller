import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/widgets/usd_format.dart';

/// "Recent Flight Bookings (API Status)" card.
class RecentFlightBookingsCard extends StatelessWidget {
  const RecentFlightBookingsCard({
    required this.apiLabel,
    required this.isApiActive,
    required this.bookings,
    super.key,
  });

  final String apiLabel;
  final bool isApiActive;
  final List<FlightBookingSummaryEntity> bookings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsetsDirectional.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            l10n.recentFlightBookingsTitle,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.secondary,
              height: 1.2,
            ),
          ),
          SizedBox(height: 12.h),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: StatusBadge(
              label: isApiActive
                  ? l10n.flightApiActive(apiLabel)
                  : l10n.flightApiInactive(apiLabel),
              color: isApiActive ? AppColors.success : AppColors.textSecondary,
              background:
                  isApiActive ? AppColors.successLight : AppColors.neutralBadge,
              showDot: true,
            ),
          ),
          for (final booking in bookings) ...<Widget>[
            SizedBox(height: 12.h),
            const Divider(height: 1, thickness: 1, color: AppColors.border),
            SizedBox(height: 12.h),
            _BookingRow(booking: booking),
          ],
        ],
      ),
    );
  }
}

class _BookingRow extends StatelessWidget {
  const _BookingRow({required this.booking});

  final FlightBookingSummaryEntity booking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, color, background) = switch (booking.status) {
      FlightBookingStatus.confirmed => (
          l10n.flightStatusConfirmed,
          AppColors.success,
          AppColors.successLight,
        ),
      FlightBookingStatus.pending => (
          l10n.flightStatusPending,
          AppColors.pending,
          AppColors.pendingLight,
        ),
      FlightBookingStatus.expired => (
          l10n.flightStatusExpired,
          AppColors.textSecondary,
          AppColors.neutralBadge,
        ),
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                booking.reference,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                booking.passengerName,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textDark,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              // Airport codes stay left-to-right, so the arrow never flips.
              Text.rich(
                textDirection: TextDirection.ltr,
                TextSpan(
                  children: <InlineSpan>[
                    TextSpan(
                      text: '${booking.flightNumber} (${booking.origin} ',
                    ),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: SvgPicture.asset(
                        AssetPaths.managerArrow12,
                        width: 12.w,
                        height: 12.w,
                      ),
                    ),
                    TextSpan(text: ' ${booking.destination})'),
                  ],
                ),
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
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Text(
              formatUsd(l10n, booking.amountUsd),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.submitted,
                height: 1.2,
              ),
            ),
            SizedBox(height: 4.h),
            StatusBadge(label: label, color: color, background: background),
          ],
        ),
      ],
    );
  }
}

/// Rounded pill used for the API status and booking statuses.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    required this.label,
    required this.color,
    required this.background,
    this.showDot = false,
    super.key,
  });

  final String label;
  final Color color;
  final Color background;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (showDot) ...<Widget>[
            Container(
              width: 6.w,
              height: 6.w,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: color,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
