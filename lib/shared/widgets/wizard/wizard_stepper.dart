import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Numbered circles joined by a line; done steps turn green with a check.
class WizardStepper extends StatelessWidget {
  const WizardStepper({
    required this.labels,
    required this.current,
    super.key,
  });

  final List<String> labels;

  /// Index of the step on screen.
  final int current;

  @override
  Widget build(BuildContext context) {
    final itemWidth = 64.w;

    return Stack(
      children: <Widget>[
        PositionedDirectional(
          top: 17.5.w,
          start: itemWidth / 2,
          end: itemWidth / 2,
          child: Container(height: 1, color: AppColors.border),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            for (var i = 0; i < labels.length; i++)
              SizedBox(
                width: itemWidth,
                child: _StepItem(
                  number: i + 1,
                  label: labels[i],
                  isDone: i < current,
                  isCurrent: i == current,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _StepItem extends StatelessWidget {
  const _StepItem({
    required this.number,
    required this.label,
    required this.isDone,
    required this.isCurrent,
  });

  final int number;
  final String label;
  final bool isDone;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final background = isDone
        ? AppColors.success
        : isCurrent
            ? AppColors.secondary
            : AppColors.border;

    return Column(
      children: <Widget>[
        Container(
          width: 35.w,
          height: 35.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFE2E2E2)),
          ),
          child: isDone
              ? SvgPicture.asset(
                  AssetPaths.addHotelStepCheckIcon,
                  width: 35.w,
                  height: 35.w,
                )
              : Text(
                  '$number',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: isCurrent ? AppColors.white : AppColors.black,
                  ),
                ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.visible,
          softWrap: false,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 10.sp,
            color: isCurrent ? AppColors.secondary : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
