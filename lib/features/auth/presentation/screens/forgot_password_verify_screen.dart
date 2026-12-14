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
import 'package:sb_relax_and_travel_seller/features/auth/presentation/widgets/otp_code_input.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';

class ForgotPasswordVerifyScreen extends StatefulWidget {
  const ForgotPasswordVerifyScreen({
    required this.email,
    super.key,
  });

  final String email;

  @override
  State<ForgotPasswordVerifyScreen> createState() =>
      _ForgotPasswordVerifyScreenState();
}

class _ForgotPasswordVerifyScreenState
    extends State<ForgotPasswordVerifyScreen> {
  String _code = '';
  String? _localError;

  void _verify() {
    if (_code.length < 4) {
      setState(() {
        _localError = context.l10n.invalidVerificationCode;
      });
      return;
    }
    setState(() {
      _localError = null;
    });
    context.read<AuthBloc>().add(
          VerifyResetCodeSubmitted(email: widget.email, code: _code),
        );
  }

  void _resend() {
    context.read<AuthBloc>().add(
          ForgotPasswordSubmitted(email: widget.email),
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
          l10n.verifyCodeAppBarTitle,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthResetCodeVerified) {
            context.pushNamed(
              AppRouter.resetPasswordRouteName,
              extra: ResetPasswordPassArgs(
                email: state.email,
                code: state.code,
              ),
            );
          } else if (state is AuthForgotPasswordCodeSent) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(l10n.otpResentSuccess)),
              );
          } else if (state is AuthError) {
            setState(() {
              _localError = state.message;
            });
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          final errorMessage = _localError;

          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w,
                vertical: 32.h,
              ),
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
                      AssetPaths.authMailCircleIcon,
                      width: 36.w,
                      height: 36.w,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    l10n.checkYourEmailTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
                    child: Text(
                      l10n.verifyEmailSubtitle(widget.email),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  OtpCodeInput(
                    hasError: errorMessage != null,
                    onChanged: (value) {
                      _code = value;
                      if (_localError != null) {
                        setState(() {
                          _localError = null;
                        });
                      }
                    },
                  ),
                  if (errorMessage != null) ...<Widget>[
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        SvgPicture.asset(
                          AssetPaths.authInfoErrorIcon,
                          width: 16.w,
                          height: 16.w,
                          colorFilter: const ColorFilter.mode(
                            AppColors.error,
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Flexible(
                          child: Text(
                            errorMessage,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  SizedBox(height: 24.h),
                  AuthPrimaryButton(
                    label: l10n.verifyButton,
                    isLoading: isLoading,
                    onPressed: _verify,
                  ),
                  SizedBox(height: 24.h),
                  Text.rich(
                    TextSpan(
                      text: '${l10n.didntReceiveCode} ',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                      children: <InlineSpan>[
                        TextSpan(
                          text: l10n.resendCodeLink,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = _resend,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
