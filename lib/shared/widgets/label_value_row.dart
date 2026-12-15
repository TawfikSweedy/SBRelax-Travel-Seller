import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Gray label on the start, bold value on the end.
class LabelValueRow extends StatelessWidget {
  const LabelValueRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
    this.forceLtrValue = false,
    super.key,
  });

  final String label;
  final String value;
  final Color valueColor;

  /// For phone numbers and emails, which read left-to-right everywhere.
  final bool forceLtrValue;

  @override
  Widget build(BuildContext context) {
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
        // Align keeps an LTR value at the row's end in RTL layouts too.
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.topEnd,
            child: Text(
              value,
              textAlign: TextAlign.end,
              // Otherwise the value keeps its own script's direction, so an
              // English "Thank you!" keeps its "!" at the end in RTL too.
              textDirection:
                  forceLtrValue || !Bidi.detectRtlDirectionality(value)
                      ? TextDirection.ltr
                      : TextDirection.rtl,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: valueColor,
                height: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
