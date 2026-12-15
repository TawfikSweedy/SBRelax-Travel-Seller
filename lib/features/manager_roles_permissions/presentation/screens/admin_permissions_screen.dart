import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/access_level_selector.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/allowed_countries_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/job_title_section.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/roles_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Permissions & Job Title Assignment" for one admin.
///
/// Read-only unless the API grants the viewer write access; closes with
/// `true` after a save.
class AdminPermissionsScreen extends StatelessWidget {
  const AdminPermissionsScreen({required this.adminId, super.key});

  final String adminId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AdminPermissionsBloc, AdminPermissionsState>(
      listenWhen: (previous, current) =>
          (!previous.saved && current.saved) ||
          (current.saveError != null &&
              previous.saveError != current.saveError),
      listener: (context, state) {
        if (state.saved) {
          context.pop(true);
          return;
        }
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.saveError!)));
      },
      builder: (context, state) {
        final bloc = context.read<AdminPermissionsBloc>();
        final details = state.details;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            centerTitle: true,
            title: Text(
              l10n.permissionsAssignmentTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar:
              details == null ? null : _ActionBar(state: state),
          body: details == null
              ? state.status == AdminPermissionsStatus.failure
                  ? ErrorView(
                      message: state.errorMessage ?? l10n.errorTitle,
                      onRetry: () => bloc.add(LoadAdminPermissions(adminId)),
                    )
                  : const LoadingView()
              : _Body(state: state, details: details),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state, required this.details});

  final AdminPermissionsState state;
  final AdminPermissionsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AdminPermissionsBloc>();
    final editable = state.canEdit && !state.isSaving;
    final admin = details.admin;

    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.adminNameWithEmail(admin.fullName, admin.email),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            DotBadge(
              label: accessLevelLabel(l10n, details.viewerAccess),
              color: accessLevelColor(details.viewerAccess),
              background: accessLevelTint(details.viewerAccess),
              showDot: false,
            ),
          ],
        ),
        SizedBox(height: 16.h),
        JobTitleSection(
          jobTitle: state.jobTitle,
          presets: details.jobTitlePresets,
          onChanged: editable ? (t) => bloc.add(JobTitleChanged(t)) : null,
          errorText: state.inputError == PermissionsInputError.jobTitle
              ? l10n.jobTitleRequiredError
              : null,
        ),
        SizedBox(height: 16.h),
        Text(
          l10n.moduleAccessTitle,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 16.h),
        AllowedCountriesCard(
          countries: details.countries,
          selectedCodes: state.allowedCountryCodes,
          allSelected: state.allCountriesSelected,
          onToggle:
              editable ? (code) => bloc.add(AllowedCountryToggled(code)) : null,
          onToggleAll:
              editable ? () => bloc.add(const AllCountriesToggled()) : null,
          errorText: state.inputError == PermissionsInputError.countries
              ? l10n.countriesRequiredError
              : null,
        ),
        if (details.modules.isNotEmpty) ...<Widget>[
          SizedBox(height: 16.h),
          SettingsCard(
            padding: EdgeInsetsDirectional.all(14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final (i, module) in details.modules.indexed) ...<Widget>[
                  if (i > 0)
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(vertical: 10.h),
                      child: const Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.border,
                      ),
                    ),
                  Text(
                    moduleLabel(l10n, module),
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  AccessLevelSelector(
                    value: state.levelOf(module.key),
                    onChanged: editable
                        ? (level) =>
                            bloc.add(ModuleLevelChanged(module.key, level))
                        : null,
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Cancel only on the read-only page; Cancel and Save when editable.
class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.state});

  final AdminPermissionsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final textStyle = TextStyle(fontSize: 16.sp);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.actionBarBorder)),
      ),
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 12.h),
      child: SafeArea(
        top: false,
        child: Row(
          children: <Widget>[
            Expanded(
              child: SizedBox(
                height: 40.h,
                child: OutlinedButton(
                  onPressed: state.isSaving ? null : () => context.pop(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.secondary,
                    side: const BorderSide(color: AppColors.secondary),
                    shape: shape,
                  ),
                  child: Text(l10n.cancelButton, style: textStyle),
                ),
              ),
            ),
            if (state.canEdit) ...<Widget>[
              SizedBox(width: 12.w),
              Expanded(
                child: SizedBox(
                  height: 40.h,
                  child: ElevatedButton(
                    onPressed: state.isDirty && !state.isSaving
                        ? () => context
                            .read<AdminPermissionsBloc>()
                            .add(const SavePermissionsRequested())
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.white,
                      disabledBackgroundColor:
                          AppColors.secondary.withValues(alpha: 0.4),
                      disabledForegroundColor: AppColors.white,
                      elevation: 0,
                      shape: shape,
                    ),
                    child: state.isSaving
                        ? SizedBox(
                            width: 18.w,
                            height: 18.w,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.white,
                            ),
                          )
                        : Text(
                            l10n.saveChangesButton,
                            style: textStyle.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
