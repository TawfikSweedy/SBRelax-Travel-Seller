import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Light "All countries" pill on the Manager list pages.
class CountryFilterPill extends StatelessWidget {
  const CountryFilterPill({
    required this.label,
    required this.onTap,
    super.key,
  });

  final String label;
  final VoidCallback onTap;

  static const ColorFilter _navy =
      ColorFilter.mode(AppColors.secondary, BlendMode.srcIn);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20.r);

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: radius,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SvgPicture.asset(
                AssetPaths.reqGlobe14,
                width: 13.w,
                height: 13.w,
                colorFilter: _navy,
              ),
              SizedBox(width: 4.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                  height: 1.2,
                ),
              ),
              SizedBox(width: 4.w),
              SvgPicture.asset(
                AssetPaths.managerDown12,
                width: 11.w,
                height: 11.w,
                colorFilter: _navy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
