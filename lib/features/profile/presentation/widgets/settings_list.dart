import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Titled group of [SettingsRow]s on the light list surface.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.rows,
    super.key,
  });

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          width: double.infinity,
          padding: EdgeInsetsDirectional.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.listSurface,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: <Widget>[
              for (var i = 0; i < rows.length; i++) ...<Widget>[
                if (i > 0)
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 12.w,
                    endIndent: 12.w,
                    color: AppColors.border,
                  ),
                rows[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// White card with the light border used across the settings pages.
class SettingsCard extends StatelessWidget {
  const SettingsCard({required this.child, super.key, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

/// Icon + label row; shows a chevron unless [isSoon] is set.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.icon,
    required this.label,
    super.key,
    this.onTap,
    this.value,
    this.isSoon = false,
  });

  /// SVG asset path of the 23px design icon.
  final String icon;
  final String label;
  final VoidCallback? onTap;

  /// Short text before the chevron, like the current language.
  final String? value;

  /// Not available yet: shows a "Soon" badge and ignores taps.
  final bool isSoon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isSoon ? null : onTap,
      child: Padding(
        // 30-high row with 8 between the row and each divider.
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.w,
          vertical: 8.h,
        ),
        child: SizedBox(
          height: 30.h,
          child: Row(
            children: <Widget>[
              SvgIcon(icon, size: 23, color: AppColors.secondary),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (isSoon)
                const SoonBadge()
              else ...<Widget>[
                if (value != null) ...<Widget>[
                  Text(
                    value!,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(width: 4.w),
                ],
                const RowChevron(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class RowChevron extends StatelessWidget {
  const RowChevron({
    super.key,
    this.size = 16,
    this.color = AppColors.textSecondary,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DirectionalIcon(
      child: SvgIcon(
        size >= 18 ? AssetPaths.moreRight18 : AssetPaths.moreRight16,
        size: size,
        color: color,
      ),
    );
  }
}

class SoonBadge extends StatelessWidget {
  const SoonBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.pendingLight,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        context.l10n.soonBadge,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.pending,
        ),
      ),
    );
  }
}
