import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Outlined navy "Filter & Sort" button.
class FilterSortButton extends StatelessWidget {
  const FilterSortButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.secondary),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: 32.h,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const SvgIcon(
                AssetPaths.carsFilterIcon,
                size: 14,
                color: AppColors.secondary,
              ),
              SizedBox(width: 6.w),
              Text(
                context.l10n.filterSortButton,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.secondary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
