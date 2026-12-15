import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

/// "Action Required (Pending Tasks)" card.
class PendingTasksCard extends StatelessWidget {
  const PendingTasksCard({
    required this.pendingEVisas,
    required this.pendingCompanySetups,
    required this.totalPending,
    required this.onEVisasTap,
    required this.onCompanySetupsTap,
    super.key,
  });

  final int pendingEVisas;
  final int pendingCompanySetups;
  final int totalPending;
  final VoidCallback onEVisasTap;
  final VoidCallback onCompanySetupsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const divider = Divider(height: 1, thickness: 1, color: AppColors.border);

    return Container(
      padding: EdgeInsetsDirectional.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: AppColors.cardShadow,
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              SvgPicture.asset(
                AssetPaths.managerBellIcon,
                width: 16.w,
                height: 16.w,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  l10n.pendingTasksTitle,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            l10n.pendingTasksMessage,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          SizedBox(height: 12.h),
          divider,
          _TaskRow(
            iconPath: AssetPaths.managerPassportIcon,
            iconBackground: AppColors.documentTile,
            label: l10n.eVisasAwaitingReview,
            count: pendingEVisas,
            onTap: onEVisasTap,
          ),
          divider,
          _TaskRow(
            iconPath: AssetPaths.managerBriefIcon,
            iconBackground: AppColors.newRequestLight,
            label: l10n.companySetupsPending,
            count: pendingCompanySetups,
            onTap: onCompanySetupsTap,
          ),
          divider,
          SizedBox(height: 12.h),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.totalPendingLabel,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              Text(
                '$totalPending',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.attention,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.iconPath,
    required this.iconBackground,
    required this.label,
    required this.count,
    required this.onTap,
  });

  final String iconPath;
  final Color iconBackground;
  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        // 12 gap above and below each 32px row, as in the card's auto layout.
        padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
        child: Row(
          children: <Widget>[
            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(7.r),
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(iconPath, width: 16.w, height: 16.w),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.attention,
                height: 1.2,
              ),
            ),
            SizedBox(width: 6.w),
            SvgPicture.asset(
              AssetPaths.moreRight16,
              width: 16.w,
              height: 16.w,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
