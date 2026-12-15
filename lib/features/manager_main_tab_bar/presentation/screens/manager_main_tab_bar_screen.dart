import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';

/// Manager App shell: Home, Approvals, Modules, Messages, More.
///
/// Each tab is a router branch with its own navigation stack, so pages
/// opened from a tab (e.g. Modules › E-Visas) keep the bottom bar.
class ManagerMainTabBarScreen extends StatelessWidget {
  const ManagerMainTabBarScreen({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _selectTab(int index) => navigationShell.goBranch(
        index,
        // Tapping the open tab again goes back to its first page.
        initialLocation: index == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabs = <(String, String)>[
      (AssetPaths.navHomeIcon, l10n.tabHome),
      (AssetPaths.navApprovalsIcon, l10n.tabApprovals),
      (AssetPaths.navModulesIcon, l10n.tabModules),
      (AssetPaths.moreMsg23, l10n.tabMessages),
      (AssetPaths.navMoreIcon, l10n.tabMore),
    ];

    return BlocListener<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) =>
          current.feedback == ProfileFeedback.signedOut,
      listener: (context, state) => context.goNamed(AppRouter.signInRouteName),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: navigationShell,
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            border: Border(
              top: BorderSide(color: AppColors.segmentBackground),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(24.w, 16.h, 24.w, 8.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  for (var i = 0; i < tabs.length; i++)
                    _NavItem(
                      iconPath: tabs[i].$1,
                      label: tabs[i].$2,
                      isSelected: navigationShell.currentIndex == i,
                      onTap: () => _selectTab(i),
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

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.iconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String iconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.otpPlaceholder;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgPicture.asset(
            iconPath,
            width: 23.w,
            height: 23.w,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: color,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
