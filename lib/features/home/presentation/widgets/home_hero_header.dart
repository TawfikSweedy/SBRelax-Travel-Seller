import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

class HomeHeroHeader extends StatelessWidget {
  const HomeHeroHeader({
    required this.firstName,
    required this.isVerifiedPartner,
    required this.onRefresh,
    required this.onAddHotel,
    required this.onAddCar,
    super.key,
  });

  final String firstName;
  final bool isVerifiedPartner;
  final VoidCallback onRefresh;
  final VoidCallback onAddHotel;
  final VoidCallback onAddCar;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final initial =
        firstName.isNotEmpty ? firstName.substring(0, 1).toUpperCase() : 'A';

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: <Color>[
            Color(0xFF022345),
            Color(0xFF063A52),
            Color(0xFF00796B),
          ],
          stops: <double>[0, 0.65, 1],
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Opacity(
              opacity: 0.12,
              child: Image.asset(
                AssetPaths.homeHeroBg,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            child: Image.asset(
                              AssetPaths.logo,
                              fit: BoxFit.contain,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                l10n.brandNameUpper,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white,
                                ),
                              ),
                              Text(
                                l10n.agentWorkspaceLabel,
                                style: TextStyle(
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF7FE3D6),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: <Widget>[
                          InkWell(
                            onTap: onRefresh,
                            borderRadius: BorderRadius.circular(18.r),
                            child: Container(
                              width: 36.w,
                              height: 36.w,
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: SvgPicture.asset(
                                AssetPaths.homeRefreshIcon,
                                width: 18.w,
                                height: 18.w,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w),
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
                    ],
                  ),
                  SizedBox(height: 22.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: <Widget>[
                      _HeroPill(
                        leading: Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: const BoxDecoration(
                            color: Color(0xFF35E3B0),
                            shape: BoxShape.circle,
                          ),
                        ),
                        label: l10n.liveAgentSystem,
                      ),
                      if (isVerifiedPartner)
                        _HeroPill(
                          leading: SvgPicture.asset(
                            AssetPaths.authShieldIcon,
                            width: 12.w,
                            height: 12.w,
                            colorFilter: const ColorFilter.mode(
                              AppColors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          label: l10n.verifiedPartnerAccount,
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    l10n.welcomeBackName(firstName),
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    l10n.homeHeroSubtitle,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFFD6E4EE),
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _HeroActionButton(
                          label: l10n.addHotelButton,
                          onTap: onAddHotel,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _HeroActionButton(
                          label: l10n.addCarButton,
                          onTap: onAddCar,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({
    required this.leading,
    required this.label,
  });

  final Widget leading;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          leading,
          SizedBox(width: 6.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroActionButton extends StatelessWidget {
  const _HeroActionButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: 40.h),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 12.w,
            vertical: 10.h,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SvgPicture.asset(
              AssetPaths.homePlusIcon,
              width: 18.w,
              height: 18.w,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 8.w),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
