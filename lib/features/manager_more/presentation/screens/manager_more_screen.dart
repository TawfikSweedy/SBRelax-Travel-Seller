import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/app/bloc/locale_cubit.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_more/presentation/widgets/admin_profile_card.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_buttons.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_dialogs.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';

/// Manager App "More": the admin card, Roles & Permissions, language and
/// log out.
class ManagerMoreScreen extends StatelessWidget {
  const ManagerMoreScreen({super.key});

  /// The shell sends the user to sign in once the bloc reports it.
  Future<void> _logOut(BuildContext context) async {
    final bloc = context.read<ProfileBloc>();
    if (!await showLogOutDialog(context)) return;
    bloc.add(const SignOutRequested());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          l10n.moreTitle,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
        children: <Widget>[
          // The admin's name comes with the home overview.
          BlocBuilder<ManagerHomeBloc, ManagerHomeState>(
            builder: (context, state) => AdminProfileCard(
              name: state is ManagerHomeLoaded ? state.overview.adminName : '',
              role: l10n.superAdminRole,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsetsDirectional.symmetric(vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.listSurface,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              children: <Widget>[
                SettingsRow(
                  icon: AssetPaths.managerShield23,
                  label: l10n.moduleRolesPermissions,
                  onTap: () =>
                      context.goNamed(AppRouter.managerAdminTeamRouteName),
                ),
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 12.w,
                  endIndent: 12.w,
                  color: AppColors.border,
                ),
                SettingsRow(
                  icon: AssetPaths.moreGlobe23,
                  label: l10n.switchLanguageLabel,
                  onTap: () => context.read<LocaleCubit>().toggleLocale(),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SettingsOutlinedButton(
            label: l10n.logOutButton,
            icon: AssetPaths.moreLogout18,
            color: AppColors.error,
            onPressed: () => _logOut(context),
          ),
        ],
      ),
    );
  }
}
