import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// One value line of a [LabelLinesRow].
typedef ValueLine = ({String text, bool ltr});

TextDirection _directionOf(ValueLine line) =>
    line.ltr || !Bidi.detectRtlDirectionality(line.text)
        ? TextDirection.ltr
        : TextDirection.rtl;

/// Gray label on the start; one or more bold lines stacked on the end.
///
/// Lines marked `ltr` (phones, emails) read left-to-right everywhere; the
/// others keep their own script's direction.
class LabelLinesRow extends StatelessWidget {
  const LabelLinesRow({required this.label, required this.lines, super.key});

  final String label;
  final List<ValueLine> lines;

  @override
  Widget build(BuildContext context) {
    // Lines keep their own direction, so align them to the page's end
    // rather than to each line's own end.
    final align = Directionality.of(context) == TextDirection.rtl
        ? TextAlign.left
        : TextAlign.right;

    return LabelTrailingRow(
      label: label,
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          for (final (i, line) in lines.indexed) ...<Widget>[
            if (i > 0) SizedBox(height: 2.h),
            Text(
              line.text,
              textAlign: align,
              textDirection: _directionOf(line),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                height: 1.2,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Gray label on the start and any [trailing] widget on the end.
class LabelTrailingRow extends StatelessWidget {
  const LabelTrailingRow({
    required this.label,
    required this.trailing,
    super.key,
  });

  final String label;
  final Widget trailing;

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
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.topEnd,
            child: trailing,
          ),
        ),
      ],
    );
  }
}
