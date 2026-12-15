import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Gray label on the start; a bold value over a bold [subValue] on the end.
///
/// The [subValue] (an email or a phone) always reads left-to-right.
class LabelStackedValueRow extends StatelessWidget {
  const LabelStackedValueRow({
    required this.label,
    required this.value,
    required this.subValue,
    super.key,
  });

  final String label;
  final String value;
  final String subValue;

  @override
  Widget build(BuildContext context) {
    final valueStyle = TextStyle(
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.2,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(value, textAlign: TextAlign.end, style: valueStyle),
              SizedBox(height: 2.h),
              Text(
                subValue,
                textDirection: TextDirection.ltr,
                style: valueStyle,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
