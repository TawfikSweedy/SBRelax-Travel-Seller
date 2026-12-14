import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  static const int _minLength = 6;

  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<ProfileBloc>().add(
          ChangePasswordRequested(
            currentPassword: _currentController.text,
            newPassword: _newController.text,
          ),
        );
  }

  void _onStateChanged(BuildContext context, ProfileState state) {
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (state.feedback == ProfileFeedback.passwordChanged) {
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.passwordChangedMessage)),
      );
      Navigator.of(context).pop();
    } else if (state.error != null) {
      messenger.showSnackBar(SnackBar(content: Text(state.error!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocListener<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) =>
          current.feedback == ProfileFeedback.passwordChanged ||
          current.error != null,
      listener: _onStateChanged,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: WizardAppBar(
          title: l10n.changePasswordTitle,
          onBack: () => Navigator.of(context).maybePop(),
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: <Widget>[
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      16.w,
                      16.h,
                      16.w,
                      24.h,
                    ),
                    children: <Widget>[
                      Text(
                        l10n.changePasswordSubtitle,
                        style: TextStyle(
                          fontSize: 14.sp,
                          height: 1.4,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      AuthTextField(
                        controller: _currentController,
                        label: l10n.currentPasswordLabel,
                        hint: l10n.currentPasswordHint,
                        prefixSvgPath: AssetPaths.authLockIcon,
                        isPassword: true,
                        isRequired: true,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            (value ?? '').isEmpty ? l10n.requiredField : null,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        controller: _newController,
                        label: l10n.newPasswordLabel,
                        hint: l10n.newPasswordHint,
                        prefixSvgPath: AssetPaths.authLockIcon,
                        isPassword: true,
                        isRequired: true,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          final password = value ?? '';
                          if (password.isEmpty) return l10n.requiredField;
                          if (password.length < _minLength) {
                            return l10n.passwordTooShortError;
                          }
                          if (password == _currentController.text) {
                            return l10n.samePasswordError;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        controller: _confirmController,
                        label: l10n.confirmPasswordLabel,
                        hint: l10n.confirmNewPasswordHint,
                        prefixSvgPath: AssetPaths.authLockIcon,
                        isPassword: true,
                        isRequired: true,
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if ((value ?? '').isEmpty) return l10n.requiredField;
                          if (value != _newController.text) {
                            return l10n.passwordsDoNotMatchError;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 16.h),
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  buildWhen: (previous, current) =>
                      previous.isSaving != current.isSaving,
                  builder: (context, state) => SettingsPrimaryButton(
                    label: l10n.saveButton,
                    isLoading: state.isSaving,
                    onPressed: _submit,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
