import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Outlined cancel + filled confirm buttons pinned to the bottom.
///
/// Without a [cancelLabel] only the confirm button shows, full width.
class DecisionActionBar extends StatelessWidget {
  const DecisionActionBar({
    required this.confirmLabel,
    required this.isBusy,
    required this.onConfirm,
    this.cancelLabel,
    this.onCancel,
    super.key,
  });

  final String? cancelLabel;
  final String confirmLabel;
  final bool isBusy;
  final VoidCallback? onCancel;

  /// `null` disables the confirm button.
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final size = Size.fromHeight(40.h);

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
              if (cancelLabel != null) ...<Widget>[
                Expanded(
                  child: OutlinedButton(
                    onPressed: isBusy ? null : onCancel,
                    style: OutlinedButton.styleFrom(
                      minimumSize: size,
                      shape: shape,
                      foregroundColor: AppColors.secondary,
                      side: const BorderSide(color: AppColors.secondary),
                      textStyle: TextStyle(fontSize: 16.sp),
                    ),
                    child: Text(cancelLabel!),
                  ),
                ),
                SizedBox(width: 12.w),
              ],
              Expanded(
                child: FilledButton(
                  onPressed: isBusy ? null : onConfirm,
                  style: FilledButton.styleFrom(
                    minimumSize: size,
                    shape: shape,
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    textStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: isBusy
                      ? SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.white,
                          ),
                        )
                      : Text(confirmLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
