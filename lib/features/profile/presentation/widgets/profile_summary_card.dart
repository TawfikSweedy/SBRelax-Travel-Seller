import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Navy-to-teal gradient behind the profile card on the More tab.
const LinearGradient profileCardGradient = LinearGradient(
  begin: Alignment(-1.24, -0.68),
  end: Alignment(0.36, 0.52),
  colors: <Color>[
    AppColors.secondary,
    AppColors.profileGradientMid,
    AppColors.profileGradientEnd,
  ],
  stops: <double>[0, 0.65, 1],
);

/// Avatar, name, company and verification state; opens the profile.
class ProfileSummaryCard extends StatelessWidget {
  const ProfileSummaryCard({
    required this.profile,
    required this.onTap,
    super.key,
  });

  final SellerProfile profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final role = profile.role == 'manager' ? l10n.roleManager : l10n.roleAgent;
    final subtitle = <String>[
      if (profile.companyName.isNotEmpty) profile.companyName,
      role,
    ].join(' · ');

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          padding: EdgeInsetsDirectional.all(14.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            gradient: profileCardGradient,
          ),
          child: Row(
            children: <Widget>[
              ProfileAvatar(initial: profile.initial),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      profile.fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.mutedLight,
                      ),
                    ),
                    if (profile.isVerifiedPartner) ...<Widget>[
                      SizedBox(height: 4.h),
                      Row(
                        children: <Widget>[
                          const SvgIcon(AssetPaths.moreShield12, size: 12),
                          SizedBox(width: 4.w),
                          Text(
                            l10n.verifiedPartnerLabel,
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.verifiedOnDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              const RowChevron(size: 18, color: AppColors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({required this.initial, super.key, this.size = 52});

  final String initial;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.w,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: Text(
        initial,
        style: TextStyle(
          fontSize: (size * 0.42).sp,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),
      ),
    );
  }
}
