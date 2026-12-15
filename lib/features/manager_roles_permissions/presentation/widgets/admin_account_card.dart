import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/roles_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';

/// One admin on the team, with the permissions button for other admins.
class AdminAccountCard extends StatelessWidget {
  const AdminAccountCard({
    required this.admin,
    required this.onAssignPermissions,
    super.key,
  });

  final AdminAccountEntity admin;
  final VoidCallback onAssignPermissions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final color = adminRoleColor(admin.role);

    return SettingsCard(
      padding: EdgeInsetsDirectional.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 40.w,
                height: 40.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  admin.initials,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      admin.fullName,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondary,
                        height: 1.2,
                      ),
                    ),
                    if (admin.jobTitle.isNotEmpty) ...<Widget>[
                      SizedBox(height: 2.h),
                      Text(
                        admin.jobTitle,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textSecondary,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              DotBadge(
                label: admin.isActive ? l10n.statusActive : l10n.statusInactive,
                color: admin.isActive
                    ? AppColors.success
                    : AppColors.textSecondary,
                background: admin.isActive
                    ? AppColors.successLight
                    : AppColors.surfaceMuted,
              ),
              if (admin.isCurrentUser)
                DotBadge(
                  label: l10n.youBadge,
                  color: AppColors.secondary,
                  background: AppColors.documentTile,
                  showDot: false,
                ),
            ],
          ),
          SizedBox(height: 10.h),
          LabelValueRow(
            label: l10n.emailLabel,
            value: admin.email,
            forceLtrValue: true,
          ),
          SizedBox(height: 10.h),
          LabelValueRow(
            label: l10n.roleLabel,
            value: adminRoleLabel(l10n, admin.role),
          ),
          SizedBox(height: 10.h),
          LabelValueRow(
            label: l10n.lastLoginLabel,
            value: formatAdminDate(admin.lastLoginAt, locale),
          ),
          SizedBox(height: 10.h),
          LabelValueRow(
            label: l10n.createdLabel,
            value: formatAdminDate(admin.createdAt, locale),
          ),
          if (admin.canAssignPermissions) ...<Widget>[
            SizedBox(height: 10.h),
            SizedBox(
              height: 34.h,
              child: OutlinedButton(
                onPressed: onAssignPermissions,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.secondary,
                  side: const BorderSide(color: AppColors.secondary),
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  l10n.permissionsAssignmentButton,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
