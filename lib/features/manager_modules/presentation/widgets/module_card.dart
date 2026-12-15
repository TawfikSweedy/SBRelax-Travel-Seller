import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

class ModuleCard extends StatelessWidget {
  const ModuleCard({required this.module, required this.onTap, super.key});

  final ManagerModuleEntity module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (iconPath, iconBackground) = _iconFor(module.type);
    final isRead = module.access == ModuleAccess.read;
    final radius = BorderRadius.circular(12.r);

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsetsDirectional.all(14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius: BorderRadius.circular(9.r),
                    ),
                    alignment: Alignment.center,
                    child:
                        SvgPicture.asset(iconPath, width: 20.w, height: 20.w),
                  ),
                  const Spacer(),
                  if (module.pendingCount > 0) _CountPill(module.pendingCount),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                _titleFor(l10n, module.type),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 8.w,
                  vertical: 3.h,
                ),
                decoration: BoxDecoration(
                  color:
                      isRead ? AppColors.pendingLight : AppColors.successLight,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  isRead ? l10n.accessRead : l10n.accessWriteReply,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: isRead ? AppColors.pending : AppColors.success,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static (String, Color) _iconFor(ManagerModuleType type) => switch (type) {
        ManagerModuleType.flightBookings => (
            AssetPaths.managerPlaneIcon,
            AppColors.moduleNavy,
          ),
        ManagerModuleType.eVisas => (
            AssetPaths.managerPassportIcon,
            AppColors.documentTile,
          ),
        ManagerModuleType.businessSetup => (
            AssetPaths.managerBriefIcon,
            AppColors.newRequestLight,
          ),
        ManagerModuleType.hotelListings => (
            AssetPaths.managerHotelIcon,
            AppColors.primaryLight,
          ),
        ManagerModuleType.carListings => (
            AssetPaths.managerCarIcon,
            AppColors.moduleOrange,
          ),
        ManagerModuleType.touristTrips => (
            AssetPaths.managerMapIcon,
            AppColors.moduleYellow,
          ),
        ManagerModuleType.messages => (
            AssetPaths.managerMsgIcon,
            AppColors.successLight,
          ),
        ManagerModuleType.newsletter => (
            AssetPaths.managerMailIcon,
            AppColors.documentTile,
          ),
        ManagerModuleType.rolesPermissions => (
            AssetPaths.managerUsersIcon,
            AppColors.newRequestLight,
          ),
      };

  static String _titleFor(AppLocalizations l10n, ManagerModuleType type) =>
      switch (type) {
        ManagerModuleType.flightBookings => l10n.moduleFlightBookings,
        ManagerModuleType.eVisas => l10n.moduleEVisas,
        ManagerModuleType.businessSetup => l10n.moduleBusinessSetup,
        ManagerModuleType.hotelListings => l10n.moduleHotelListings,
        ManagerModuleType.carListings => l10n.moduleCarListings,
        ManagerModuleType.touristTrips => l10n.moduleTouristTrips,
        ManagerModuleType.messages => l10n.moduleMessages,
        ManagerModuleType.newsletter => l10n.moduleNewsletter,
        ManagerModuleType.rolesPermissions => l10n.moduleRolesPermissions,
      };
}

class _CountPill extends StatelessWidget {
  const _CountPill(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.attention,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        '$count',
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
          height: 1.2,
        ),
      ),
    );
  }
}
