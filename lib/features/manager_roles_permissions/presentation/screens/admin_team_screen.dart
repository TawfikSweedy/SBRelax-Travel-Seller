import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/admin_account_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/role_info_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/roles_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Roles & Permissions – Admin Team".
class AdminTeamScreen extends StatelessWidget {
  const AdminTeamScreen({super.key});

  Future<void> _openPermissions(
    BuildContext context,
    AdminAccountEntity admin,
  ) async {
    final bloc = context.read<AdminTeamBloc>();
    final messenger = ScaffoldMessenger.of(context);
    final savedMessage = context.l10n.permissionsSavedMessage;
    final saved = await context.pushNamed<bool>(
      AppRouter.managerAdminPermissionsRouteName,
      extra: AdminPermissionsPassArgs(adminId: admin.id),
    );
    if (saved != true) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(savedMessage)));
    bloc.add(const RefreshAdminTeam());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: const AppBackButton(),
        centerTitle: true,
        title: Text(
          l10n.moduleRolesPermissions,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<AdminTeamBloc, AdminTeamState>(
        builder: (context, state) {
          final bloc = context.read<AdminTeamBloc>();
          if (state.status != AdminTeamStatus.loaded) {
            return state.status == AdminTeamStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => bloc.add(const LoadAdminTeam()),
                  )
                : const LoadingView();
          }

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshAdminTeam()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
              children: <Widget>[
                Text(
                  l10n.adminTeamTitle,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.adminTeamSubtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
                for (final (role, description) in <(AdminRole, String)>[
                  (AdminRole.superAdmin, l10n.roleSuperAdminDescription),
                  (AdminRole.admin, l10n.roleAdminDescription),
                  (AdminRole.user, l10n.roleUserDescription),
                ]) ...<Widget>[
                  SizedBox(height: 16.h),
                  RoleInfoCard(
                    title: adminRoleLabel(l10n, role),
                    color: adminRoleColor(role),
                    description: description,
                  ),
                ],
                if (state.admins.isEmpty) ...<Widget>[
                  SizedBox(height: 24.h),
                  Text(
                    l10n.noAdminsText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                for (final admin in state.admins) ...<Widget>[
                  SizedBox(height: 16.h),
                  AdminAccountCard(
                    admin: admin,
                    onAssignPermissions: () => _openPermissions(context, admin),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
