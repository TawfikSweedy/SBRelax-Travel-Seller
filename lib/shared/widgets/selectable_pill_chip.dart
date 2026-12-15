import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Rounded filter chip: navy when selected, outlined otherwise.
class SelectablePillChip extends StatelessWidget {
  const SelectablePillChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(28.r);

    return Material(
      color: isSelected ? AppColors.secondary : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: isSelected
            ? BorderSide.none
            : const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: 28.h,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
          // widthFactor keeps the chip as wide as its label.
          child: Center(
            widthFactor: 1,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.white : AppColors.textDark,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
