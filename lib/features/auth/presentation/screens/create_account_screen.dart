import 'package:flutter/gestures.dart';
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

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _companyController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _companyController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<AuthBloc>().add(
          SignUpSubmitted(
            firstName: _firstNameController.text.trim(),
            lastName: _lastNameController.text.trim(),
            companyName: _companyController.text.trim(),
            phone: _phoneController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
            role: 'agent',
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSignUpSuccess) {
            context.pushNamed(
              AppRouter.verifyEmailRouteName,
              extra: VerifyEmailPassArgs(email: state.email),
            );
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
                vertical: 35.h,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding:
                          EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                      child: Column(
                        children: <Widget>[
                          Text(
                            l10n.createAccountTitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            l10n.createAccountSubtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Center(
                      child: Container(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 14.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            SvgPicture.asset(
                              AssetPaths.authShieldIcon,
                              width: 14.w,
                              height: 14.w,
                              colorFilter: const ColorFilter.mode(
                                AppColors.primary,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              l10n.agentAccountBadge,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: AuthTextField(
                            controller: _firstNameController,
                            label: l10n.firstNameLabel,
                            hint: l10n.firstNameHint,
                            prefixSvgPath: AssetPaths.authUserIcon,
                            textInputAction: TextInputAction.next,
                            validator: (value) =>
                                (value?.trim().isEmpty ?? true)
                                    ? l10n.requiredField
                                    : null,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: AuthTextField(
                            controller: _lastNameController,
                            label: l10n.lastNameLabel,
                            hint: l10n.lastNameHint,
                            prefixSvgPath: AssetPaths.authUserIcon,
                            textInputAction: TextInputAction.next,
                            validator: (value) =>
                                (value?.trim().isEmpty ?? true)
                                    ? l10n.requiredField
                                    : null,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    AuthTextField(
                      controller: _companyController,
                      label: l10n.companyNameLabel,
                      hint: l10n.companyNameHint,
                      prefixSvgPath: AssetPaths.authCompanyIcon,
                      textInputAction: TextInputAction.next,
                      validator: (value) => (value?.trim().isEmpty ?? true)
                          ? l10n.requiredField
                          : null,
                    ),
                    SizedBox(height: 16.h),
                    AuthTextField(
                      controller: _phoneController,
                      label: l10n.phoneNumberLabel,
                      hint: l10n.phoneNumberHint,
                      prefixIconData: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      validator: (value) => (value?.trim().isEmpty ?? true)
                          ? l10n.requiredField
                          : null,
                    ),
                    SizedBox(height: 16.h),
                    AuthTextField(
                      controller: _emailController,
                      label: l10n.emailAddressLabel,
                      hint: l10n.emailHint,
                      prefixSvgPath: AssetPaths.authEmailIcon,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        final trimmed = value?.trim() ?? '';
                        if (trimmed.isEmpty) {
                          return l10n.requiredField;
                        }
                        if (!trimmed.contains('@') || !trimmed.contains('.')) {
                          return l10n.invalidEmailError;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    AuthTextField(
                      controller: _passwordController,
                      label: l10n.passwordLabel,
                      hint: l10n.passwordHint,
                      prefixSvgPath: AssetPaths.authLockIcon,
                      isPassword: true,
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
                      hint: l10n.confirmPasswordHint,
                      prefixSvgPath: AssetPaths.authLockIcon,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return l10n.requiredField;
                        }
                        if (value != _passwordController.text) {
                          return l10n.passwordsDoNotMatchError;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),
                    AuthPrimaryButton(
                      label: l10n.createAccountButton,
                      isLoading: isLoading,
                      onPressed: _submit,
                    ),
                    SizedBox(height: 24.h),
                    Center(
                      child: Text.rich(
                        TextSpan(
                          text: '${l10n.alreadyHaveAccount} ',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          children: <InlineSpan>[
                            TextSpan(
                              text: l10n.loginLink,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.pop();
                                },
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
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
