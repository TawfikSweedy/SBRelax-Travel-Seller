import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

/// Green "Active" / gray "Inactive" pill with a small switch.
///
/// A `null` [onChanged] disables it, e.g. while the change is saved.
class PlaceStatusToggle extends StatelessWidget {
  const PlaceStatusToggle({
    required this.isActive,
    required this.onChanged,
    super.key,
  });

  final bool isActive;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final radius = BorderRadius.circular(20.r);
    final onChanged = this.onChanged;

    return Semantics(
      toggled: isActive,
      enabled: onChanged != null,
      child: Opacity(
        opacity: onChanged == null ? 0.6 : 1,
        child: Material(
          color: isActive ? AppColors.mintLight : AppColors.disabledSurface,
          borderRadius: radius,
          child: InkWell(
            onTap: onChanged == null ? null : () => onChanged(!isActive),
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(4.w, 4.h, 8.w, 4.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 30.w,
                    height: 18.w,
                    padding: EdgeInsets.all(2.w),
                    alignment: isActive
                        ? AlignmentDirectional.centerEnd
                        : AlignmentDirectional.centerStart,
                    decoration: BoxDecoration(
                      color:
                          isActive ? AppColors.whatsApp : AppColors.toggleOff,
                      borderRadius: BorderRadius.circular(9.r),
                    ),
                    child: Container(
                      width: 14.w,
                      height: 14.w,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    isActive ? l10n.statusActive : l10n.statusInactive,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: isActive
                          ? AppColors.toggleOnText
                          : AppColors.textSecondary,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
