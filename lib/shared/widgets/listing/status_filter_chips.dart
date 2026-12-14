import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

class StatusFilterOption<T> {
  const StatusFilterOption({required this.value, required this.label});

  /// null means "All".
  final T? value;
  final String label;
}

/// Status chips with counts. Scrolls horizontally, or wraps when [wrap].
class StatusFilterChips<T> extends StatelessWidget {
  const StatusFilterChips({
    required this.options,
    required this.selected,
    required this.countFor,
    required this.onSelected,
    super.key,
    this.wrap = false,
  });

  final List<StatusFilterOption<T>> options;
  final T? selected;
  final int Function(T? status) countFor;
  final ValueChanged<T?> onSelected;
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    // With nothing listed at all, only "All" carries a count (per design).
    final hasItems = countFor(null) > 0;
    final chips = <Widget>[
      for (final option in options)
        _FilterChip(
          label: option.label,
          count:
              option.value == null || hasItems ? countFor(option.value) : null,
          isSelected: selected == option.value,
          onTap: () => onSelected(option.value),
        ),
    ];

    if (wrap) {
      return Wrap(spacing: 8.w, runSpacing: 8.h, children: chips);
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: <Widget>[
          for (var i = 0; i < chips.length; i++) ...<Widget>[
            if (i > 0) SizedBox(width: 8.w),
            chips[i],
          ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int? count;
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
          // No alignment here: it would stretch the chip inside a Wrap.
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  height: 1.2,
                  color: isSelected ? AppColors.white : AppColors.textDark,
                ),
              ),
              if (count != null) ...<Widget>[
                SizedBox(width: 6.w),
                Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 6.w,
                    vertical: 1.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.white.withValues(alpha: 0.25)
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Text(
                    count.toString(),
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      color: isSelected ? AppColors.white : AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
