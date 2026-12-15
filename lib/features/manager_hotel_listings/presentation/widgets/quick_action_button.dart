import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

enum QuickAction { approve, reject, chat }

/// 40×34 tinted icon button next to a card's main button.
///
/// A null [onTap] greys it out, e.g. approving an unverified agent.
class QuickActionButton extends StatelessWidget {
  const QuickActionButton({
    required this.action,
    required this.tooltip,
    required this.onTap,
    super.key,
  });

  final QuickAction action;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final (icon, color, background) = switch (action) {
      QuickAction.approve => (
          AssetPaths.managerCheck16,
          AppColors.whatsApp,
          AppColors.whatsAppLight,
        ),
      QuickAction.reject => (
          AssetPaths.managerX16,
          AppColors.error,
          AppColors.rejectLight,
        ),
      QuickAction.chat => (
          AssetPaths.managerMsg16,
          AppColors.whatsApp,
          AppColors.whatsAppLight,
        ),
    };
    final tint = enabled ? color : AppColors.textSecondary;
    final radius = BorderRadius.circular(8.r);

    return Tooltip(
      message: tooltip,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: Material(
          color: enabled ? background : AppColors.disabledSurface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: tint.withValues(alpha: 0.45)),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: SizedBox(
              width: 40.w,
              height: 34.h,
              child: Center(child: SvgIcon(icon, color: tint)),
            ),
          ),
        ),
      ),
    );
  }
}
