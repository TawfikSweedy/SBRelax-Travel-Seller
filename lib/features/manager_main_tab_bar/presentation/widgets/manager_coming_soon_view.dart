import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';

/// Stand-in for a Manager tab that is not built yet.
///
// TODO(design): replace each tab with its Figma screen.
class ManagerComingSoonView extends StatelessWidget {
  const ManagerComingSoonView({
    required this.title,
    this.showLogOut = false,
    super.key,
  });

  final String title;

  /// The More tab keeps sign-out reachable until it is built.
  final bool showLogOut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  l10n.managerSectionComingSoon,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (showLogOut) ...<Widget>[
                  SizedBox(height: 24.h),
                  TextButton(
                    onPressed: () => context
                        .read<ProfileBloc>()
                        .add(const SignOutRequested()),
                    child: Text(l10n.logOutButton),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
