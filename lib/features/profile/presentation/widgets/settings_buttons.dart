import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Filled 40-high navy button centred at the bottom of the settings pages.
class SettingsPrimaryButton extends StatelessWidget {
  const SettingsPrimaryButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.isLoading = false,
    this.color = AppColors.secondary,
    this.width = 300,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w400,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color color;

  /// Null stretches to the available width.
  final double? width;
  final double fontSize;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?.w,
      height: 40.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: color.withValues(alpha: 0.4),
          disabledForegroundColor: AppColors.white,
          elevation: 0,
          minimumSize: Size(0, 40.h),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 18.w,
                height: 18.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
            : Text(
                label,
                style: TextStyle(fontSize: fontSize.sp, fontWeight: fontWeight),
              ),
      ),
    );
  }
}

/// Outlined 40-high button, optionally with a leading icon.
class SettingsOutlinedButton extends StatelessWidget {
  const SettingsOutlinedButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.color = AppColors.secondary,
    this.fontWeight = FontWeight.w600,
  });

  final String label;
  final VoidCallback? onPressed;

  /// SVG asset path of an 18px leading icon.
  final String? icon;
  final Color color;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label,
      style: TextStyle(fontSize: 16.sp, fontWeight: fontWeight),
    );
    final style = OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color),
      minimumSize: Size(0, 40.h),
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
    );

    return SizedBox(
      width: double.infinity,
      height: 40.h,
      child: icon == null
          ? OutlinedButton(onPressed: onPressed, style: style, child: text)
          : OutlinedButton.icon(
              onPressed: onPressed,
              style: style,
              icon: SvgIcon(icon!, size: 18, color: color),
              label: text,
            ),
    );
  }
}
