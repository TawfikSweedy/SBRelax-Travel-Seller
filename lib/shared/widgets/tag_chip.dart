import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Small rounded tag, e.g. a facility or a car feature.
///
/// [highlighted] tags are light blue with bold text.
class TagChip extends StatelessWidget {
  const TagChip({required this.label, this.highlighted = false, super.key});

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color:
            highlighted ? AppColors.facilityHighlight : AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: highlighted
              ? AppColors.facilityHighlightBorder
              : AppColors.chipBorder,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: highlighted ? FontWeight.w600 : FontWeight.w400,
          color: highlighted
              ? AppColors.facilityHighlightText
              : AppColors.textDark,
          height: 1.2,
        ),
      ),
    );
  }
}
