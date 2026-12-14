import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Teal "+ Add …" button (Add New Hotel, Add Vehicle).
class AddListingButton extends StatelessWidget {
  const AddListingButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.fontSize = 15,
    this.expand = true,
  });

  final String label;
  final VoidCallback onPressed;
  final double fontSize;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      width: expand ? double.infinity : null,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: Size.zero,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SvgPicture.asset(
              AssetPaths.hotelsPlusIcon,
              width: 18.w,
              height: 18.w,
            ),
            SizedBox(width: 8.w),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: fontSize.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-width navy action button (Save Inventory, Edit Listing).
class NavyActionButton extends StatelessWidget {
  const NavyActionButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.isLoading = false,
    this.width,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.secondary.withValues(alpha: 0.4),
          disabledForegroundColor: AppColors.white,
          elevation: 0,
          minimumSize: Size.zero,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
            : Text(
                label,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                ),
              ),
      ),
    );
  }
}

/// Mirrors a directional icon (back / forward arrows) in RTL.
class DirectionalIcon extends StatelessWidget {
  const DirectionalIcon({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Transform.flip(flipX: isRtl, child: child);
  }
}
