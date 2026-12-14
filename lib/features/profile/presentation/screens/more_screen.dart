import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/app/bloc/locale_cubit.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/constants/company_info.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/open_car_form.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/open_hotel_form.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/profile_summary_card.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_buttons.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_dialogs.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';
import 'package:share_plus/share_plus.dart';

/// The "More" tab: account, business shortcuts, info pages and log out.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  void _openProfileRoute(BuildContext context, String routeName) {
    context.pushNamed(
      routeName,
      extra: ProfilePassArgs(profileBloc: context.read<ProfileBloc>()),
    );
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final localeCubit = context.read<LocaleCubit>();
    final code = await showLanguageSheet(
      context,
      localeCubit.state.languageCode,
    );
    if (code != null) await localeCubit.setLocale(Locale(code));
  }

  Future<void> _shareApp(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    final origin =
        box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    await SharePlus.instance.share(
      ShareParams(
        text: context.l10n.shareAppMessage(CompanyInfo.appShareUrl),
        sharePositionOrigin: origin,
      ),
    );
  }

  /// The sign-in page opens once [ProfileFeedback.signedOut] arrives.
  Future<void> _logOut(BuildContext context) async {
    final bloc = context.read<ProfileBloc>();
    if (!await showLogOutDialog(context)) return;
    bloc.add(const SignOutRequested());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isArabic = context.watch<LocaleCubit>().state.languageCode ==
        AppConstants.arabicLocale;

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
      body: MultiBlocListener(
        listeners: <BlocListener<ProfileBloc, ProfileState>>[
          // Home shows the same contact details; refresh it after an edit.
          BlocListener<ProfileBloc, ProfileState>(
            listenWhen: (previous, current) =>
                previous.profile != null && previous.profile != current.profile,
            listener: (context, state) =>
                context.read<HomeBloc>().add(const RefreshHomeOverview()),
          ),
          BlocListener<ProfileBloc, ProfileState>(
            listenWhen: (previous, current) =>
                current.feedback == ProfileFeedback.signedOut,
            listener: (context, state) =>
                context.goNamed(AppRouter.signInRouteName),
          ),
        ],
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async =>
              context.read<ProfileBloc>().add(const RefreshProfile()),
          child: ListView(
            padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
            children: <Widget>[
              _ProfileHeader(
                onOpen: () =>
                    _openProfileRoute(context, AppRouter.profileRouteName),
              ),
              SizedBox(height: 20.h),
              SettingsSection(
                title: l10n.yourAccountSection,
                rows: <Widget>[
                  SettingsRow(
                    icon: AssetPaths.moreUser23,
                    label: l10n.yourProfileItem,
                    onTap: () =>
                        _openProfileRoute(context, AppRouter.profileRouteName),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreLock23,
                    label: l10n.changePasswordItem,
                    onTap: () => _openProfileRoute(
                      context,
                      AppRouter.changePasswordRouteName,
                    ),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreBell23,
                    label: l10n.notificationsItem,
                    onTap: () => context.pushNamed(
                      AppRouter.notificationSettingsRouteName,
                    ),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreGlobe23,
                    label: l10n.languageItem,
                    value:
                        isArabic ? l10n.languageArabic : l10n.languageEnglish,
                    onTap: () => _pickLanguage(context),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              SettingsSection(
                title: l10n.businessSection,
                rows: <Widget>[
                  SettingsRow(
                    icon: AssetPaths.moreHotel23,
                    label: l10n.addHotelButton,
                    onTap: () => openHotelForm(context),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreCar23,
                    label: l10n.addCarForRentItem,
                    onTap: () => openCarForm(context),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreWallet23,
                    label: l10n.earningsWalletItem,
                    isSoon: true,
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreSupport23,
                    label: l10n.supportDeskItem,
                    isSoon: true,
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              SettingsSection(
                title: l10n.moreInfoSection,
                rows: <Widget>[
                  SettingsRow(
                    icon: AssetPaths.moreInfo23,
                    label: l10n.aboutUsItem,
                    onTap: () => context.pushNamed(AppRouter.aboutUsRouteName),
                  ),
                  SettingsRow(
                    icon: AssetPaths.morePhone23,
                    label: l10n.contactUsItem,
                    onTap: () => _openProfileRoute(
                      context,
                      AppRouter.contactUsRouteName,
                    ),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreMsg23,
                    label: l10n.supportItem,
                    onTap: () => context.pushNamed(AppRouter.supportRouteName),
                  ),
                  Builder(
                    builder: (rowContext) => SettingsRow(
                      icon: AssetPaths.moreShare23,
                      label: l10n.shareAppItem,
                      onTap: () => _shareApp(rowContext),
                    ),
                  ),
                  SettingsRow(
                    icon: AssetPaths.moreDoc23,
                    label: l10n.termsPrivacyItem,
                    onTap: () => context.pushNamed(AppRouter.termsRouteName),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              SettingsOutlinedButton(
                label: l10n.logOutButton,
                icon: AssetPaths.moreLogout18,
                color: AppColors.error,
                onPressed: () => _logOut(context),
              ),
              SizedBox(height: 20.h),
              Text(
                l10n.appVersion(CompanyInfo.appVersion),
                textAlign: TextAlign.center,
                style:
                    TextStyle(fontSize: 12.sp, color: AppColors.otpPlaceholder),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
          previous.status != current.status ||
          previous.profile != current.profile,
      builder: (context, state) {
        final profile = state.profile;
        if (profile != null) {
          return ProfileSummaryCard(profile: profile, onTap: onOpen);
        }
        final failed = state.status == ProfileLoadStatus.failure;
        return SettingsCard(
          child: SizedBox(
            height: 52.w,
            child: Row(
              children: <Widget>[
                const ProfileAvatar(initial: ''),
                SizedBox(width: 12.w),
                Expanded(
                  child: failed
                      ? Text(
                          context.l10n.profileLoadError,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                          ),
                        )
                      : const LinearProgressIndicator(
                          color: AppColors.primary,
                          backgroundColor: AppColors.primaryLight,
                        ),
                ),
                if (failed)
                  TextButton(
                    onPressed: () =>
                        context.read<ProfileBloc>().add(const LoadProfile()),
                    child: Text(context.l10n.retry),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
