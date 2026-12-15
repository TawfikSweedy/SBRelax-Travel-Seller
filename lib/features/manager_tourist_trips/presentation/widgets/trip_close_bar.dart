import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

/// Pinned bar with an outlined "Close" and an optional [trailing] button.
class TripCloseBar extends StatelessWidget {
  const TripCloseBar({this.trailing, super.key});

  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final trailing = this.trailing;

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.actionBarBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 12.h),
          child: Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.pop(),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size.fromHeight(40.h),
                    foregroundColor: AppColors.secondary,
                    side: const BorderSide(color: AppColors.secondary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    context.l10n.closeButton,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ),
              if (trailing != null) ...<Widget>[
                SizedBox(width: 12.w),
                Expanded(child: trailing),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
