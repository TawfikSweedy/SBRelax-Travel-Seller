import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// One bordered row of a single-choice list, with a radio dot.
///
/// With a [description] the label stays bold and the gray description sits
/// under it.
class RadioOptionTile extends StatelessWidget {
  const RadioOptionTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.description,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);

    return Semantics(
      selected: isSelected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: Material(
        color: isSelected ? AppColors.choiceSelected : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: isSelected ? AppColors.secondary : AppColors.border,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Container(
            constraints: BoxConstraints(minHeight: 40.h),
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            child: Row(
              crossAxisAlignment: description == null
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 18.w,
                  height: 18.w,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.secondary
                          : AppColors.otpPlaceholder,
                      width: isSelected ? 5.w : 1.5,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: isSelected || description != null
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                      if (description != null) ...<Widget>[
                        SizedBox(height: 2.h),
                        Text(
                          description!,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
