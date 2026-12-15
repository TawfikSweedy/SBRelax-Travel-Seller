import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

enum TripActionKind {
  /// Navy, e.g. "View".
  primary,

  /// Mint with teal text, e.g. "WhatsApp".
  soft,

  /// White with a red border, e.g. "Delete".
  danger,
}

/// 34px card button; `null` [onPressed] disables it.
class TripActionButton extends StatelessWidget {
  const TripActionButton({
    required this.label,
    required this.kind,
    required this.onPressed,
    super.key,
  });

  final String label;
  final TripActionKind kind;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (kind) {
      TripActionKind.primary => (AppColors.secondary, AppColors.white, null),
      TripActionKind.soft => (AppColors.primaryLight, AppColors.primary, null),
      TripActionKind.danger => (
          AppColors.white,
          AppColors.error,
          AppColors.error,
        ),
    };

    return SizedBox(
      height: 34.h,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: background,
          disabledForegroundColor: foreground.withValues(alpha: 0.5),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
          minimumSize: Size.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
            side: border == null ? BorderSide.none : BorderSide(color: border),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 14.sp, height: 1.2),
        ),
      ),
    );
  }
}

/// Equal-width [TripActionButton]s with 8px gaps.
class TripActionRow extends StatelessWidget {
  const TripActionRow({required this.buttons, super.key});

  final List<TripActionButton> buttons;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        for (final (i, button) in buttons.indexed) ...<Widget>[
          if (i > 0) SizedBox(width: 8.w),
          Expanded(child: button),
        ],
      ],
    );
  }
}
