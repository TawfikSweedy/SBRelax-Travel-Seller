import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Gray tile with a small label over a colored count.
class StatCountTile extends StatelessWidget {
  const StatCountTile({
    required this.label,
    required this.value,
    required this.color,
    this.valueText,
    super.key,
  });

  final String label;
  final int value;
  final Color color;

  /// Shown in place of [value], e.g. "2 new".
  final String? valueText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.statTile,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            valueText ?? '$value',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: color,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Two [StatCountTile]s side by side with equal heights.
class StatCountTileRow extends StatelessWidget {
  const StatCountTileRow({required this.start, required this.end, super.key});

  final StatCountTile start;
  final StatCountTile end;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(child: start),
          SizedBox(width: 8.w),
          Expanded(child: end),
        ],
      ),
    );
  }
}
