import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// "Pending ▾" box that opens a menu of the other statuses.
///
/// A `null` [onSelected] disables it, e.g. while the change is saved.
class InquiryStatusMenu extends StatelessWidget {
  const InquiryStatusMenu({
    required this.status,
    required this.onSelected,
    super.key,
  });

  final TourInquiryStatus status;
  final ValueChanged<TourInquiryStatus>? onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onSelected = this.onSelected;

    return PopupMenuButton<TourInquiryStatus>(
      enabled: onSelected != null,
      tooltip: l10n.changeStatusTooltip,
      onSelected: onSelected,
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      itemBuilder: (_) => <PopupMenuEntry<TourInquiryStatus>>[
        for (final option in TourInquiryStatus.values)
          if (option != status)
            PopupMenuItem<TourInquiryStatus>(
              value: option,
              height: 40.h,
              child: Text(
                inquiryStatusLabel(l10n, option),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: inquiryStatusColor(option),
                ),
              ),
            ),
      ],
      child: Opacity(
        opacity: onSelected == null ? 0.6 : 1,
        child: Container(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 10.w,
            vertical: 6.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                inquiryStatusLabel(l10n, status),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: inquiryStatusColor(status),
                  height: 1.2,
                ),
              ),
              SizedBox(width: 6.w),
              const SvgIcon(
                AssetPaths.managerDown12,
                size: 12,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
