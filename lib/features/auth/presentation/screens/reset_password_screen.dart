import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_event.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_state.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({
    required this.email,
    required this.code,
    super.key,
  });

  final String email;
  final String code;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<AuthBloc>().add(
          ResetPasswordSubmitted(
            email: widget.email,
            code: widget.code,
            newPassword: _newPasswordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: const AppBackButton(),
        title: Text(
          l10n.newPasswordAppBarTitle,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthPasswordResetSuccess) {
            context.goNamed(AppRouter.passwordUpdatedRouteName);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 32.h,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 80.w,
                      height: 80.w,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        AssetPaths.authKeyResetIcon,
                        width: 36.w,
                        height: 36.w,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      l10n.createNewPasswordTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    AuthTextField(
                      controller: _newPasswordController,
                      label: l10n.newPasswordLabel,
                      hint: l10n.newPasswordHint,
                      prefixSvgPath: AssetPaths.authLockIcon,
                      isPassword: true,
                      isRequired: true,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return l10n.requiredField;
                        }
                        if (value.length < 6) {
                          return l10n.passwordTooShortError;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    AuthTextField(
                      controller: _confirmPasswordController,
                      label: l10n.confirmPasswordLabel,
                      hint: l10n.confirmNewPasswordHint,
                      prefixSvgPath: AssetPaths.authLockIcon,
                      isPassword: true,
                      isRequired: true,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return l10n.requiredField;
                        }
                        if (value != _newPasswordController.text) {
                          return l10n.passwordsDoNotMatchError;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),
                    AuthPrimaryButton(
                      label: l10n.updatePasswordButton,
                      isLoading: isLoading,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
