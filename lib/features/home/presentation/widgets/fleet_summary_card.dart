import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';

class FleetSummaryCard extends StatelessWidget {
  const FleetSummaryCard({
    required this.summary,
    required this.onManageCarRequests,
    super.key,
  });

  final CarRentalSummaryEntity summary;
  final VoidCallback onManageCarRequests;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsetsDirectional.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0xFFC3C3C3).withValues(alpha: 0.25),
            offset: const Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              SvgPicture.asset(
                AssetPaths.homeCarIcon,
                width: 14.w,
                height: 14.w,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 6.w),
              Text(
                l10n.carRentalActivityLabel,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            l10n.fleetSummaryTitle,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            l10n.fleetSummarySubtitle,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          SizedBox(height: 12.h),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: 36.h),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onManageCarRequests,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      l10n.manageCarRequestsButton,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SvgPicture.asset(
                      AssetPaths.homeArrowRightIcon,
                      width: 14.w,
                      height: 14.w,
                      colorFilter: const ColorFilter.mode(
                        AppColors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  child: _MiniStatCard(
                    iconPath: AssetPaths.homeCarIcon,
                    label: l10n.totalVehiclesMini,
                    value: summary.totalVehicles.toString(),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _MiniStatCard(
                    iconPath: AssetPaths.homeCheckCircleIcon,
                    label: l10n.approvedVehiclesMini,
                    value: summary.approvedVehicles.toString(),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _MiniStatCard(
                    iconPath: AssetPaths.homeRequestsIcon,
                    label: l10n.rentalRequestsMini,
                    value: summary.rentalRequests.toString(),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  child: _MiniStatCard(
                    iconPath: AssetPaths.homeClockIcon,
                    label: l10n.needReviewMini,
                    value: summary.needReview.toString(),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _MiniStatCard(
                    iconPath: AssetPaths.authShieldIcon,
                    label: l10n.confirmedCompletedMini,
                    value: summary.confirmedCompleted.toString(),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _MiniStatCard(
                    iconPath: AssetPaths.homeDollarIcon,
                    label: l10n.confirmedValueMini,
                    value:
                        '\$${_formatMoney(summary.confirmedRequestValueUsd)}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatMoney(num value) {
    final intVal = value.toInt();
    final str = intVal.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      final reverseIndex = str.length - 1 - i;
      buffer.write(str[i]);
      if (reverseIndex > 0 && reverseIndex % 3 == 0) {
        buffer.write(',');
      }
    }
    return buffer.toString();
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.iconPath,
    required this.label,
    required this.value,
  });

  final String iconPath;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: EdgeInsetsDirectional.only(top: 1.h),
                child: SvgPicture.asset(
                  iconPath,
                  width: 12.w,
                  height: 12.w,
                  colorFilter: const ColorFilter.mode(
                    AppColors.textSecondary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
