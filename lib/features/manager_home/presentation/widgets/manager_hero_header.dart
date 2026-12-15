import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

class ManagerHeroHeader extends StatelessWidget {
  const ManagerHeroHeader({
    required this.adminName,
    required this.countryLabel,
    required this.onRefresh,
    required this.onCountryTap,
    super.key,
  });

  final String adminName;

  /// The picked target country, or "All countries".
  final String countryLabel;
  final VoidCallback onRefresh;
  final VoidCallback onCountryTap;

  static const ColorFilter _white =
      ColorFilter.mode(AppColors.white, BlendMode.srcIn);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final initial =
        adminName.isNotEmpty ? adminName.substring(0, 1).toUpperCase() : 'A';

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: <Color>[
            AppColors.secondary,
            AppColors.profileGradientMid,
            AppColors.profileGradientEnd,
          ],
          stops: <double>[0, 0.4643, 0.7143],
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Opacity(
              opacity: 0.12,
              child: Image.asset(AssetPaths.homeHeroBg, fit: BoxFit.cover),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 28.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 38.w,
                        height: 38.w,
                        padding: EdgeInsetsDirectional.all(5.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Image.asset(AssetPaths.logo),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              l10n.brandNameUpper,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                                height: 1.2,
                              ),
                            ),
                            Text(
                              l10n.adminPortalLabel,
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.verifiedOnDark,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: onRefresh,
                        customBorder: const CircleBorder(),
                        // The SVG carries its own translucent circle.
                        child: SvgPicture.asset(
                          AssetPaths.homeRefreshIcon,
                          width: 36.w,
                          height: 36.w,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        width: 36.w,
                        height: 36.w,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          initial,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      _HeroPill(
                        backgroundAlpha: 0.12,
                        borderAlpha: 0.2,
                        children: <Widget>[
                          SvgPicture.asset(
                            AssetPaths.moreShield12,
                            width: 12.w,
                            height: 12.w,
                            colorFilter: _white,
                          ),
                          _pillText(l10n.superAdminRole, 11),
                        ],
                      ),
                      _HeroPill(
                        backgroundAlpha: 0.14,
                        borderAlpha: 0.25,
                        onTap: onCountryTap,
                        children: <Widget>[
                          SvgPicture.asset(
                            AssetPaths.reqGlobe14,
                            width: 14.w,
                            height: 14.w,
                            colorFilter: _white,
                          ),
                          _pillText(countryLabel, 12),
                          SvgPicture.asset(
                            AssetPaths.managerDown12,
                            width: 12.w,
                            height: 12.w,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    l10n.adminControlPortalTitle,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    l10n.adminPortalSubtitle,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.mutedLight,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillText(String text, double size) => Text(
        text,
        style: TextStyle(
          fontSize: size.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
          height: 1.2,
        ),
      );
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({
    required this.backgroundAlpha,
    required this.borderAlpha,
    required this.children,
    this.onTap,
  });

  final double backgroundAlpha;
  final double borderAlpha;
  final List<Widget> children;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20.r);
    return InkWell(
      onTap: onTap,
      borderRadius: radius,
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 10.w,
          vertical: 5.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: backgroundAlpha),
          borderRadius: radius,
          border: Border.all(
            color: AppColors.white.withValues(alpha: borderAlpha),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (var i = 0; i < children.length; i++) ...<Widget>[
              if (i > 0) SizedBox(width: 6.w),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}
