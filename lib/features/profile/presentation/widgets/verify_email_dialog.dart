import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/widgets/otp_code_input.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_buttons.dart';

/// Asks for the code sent to the new email. Closing it drops the change.
Future<void> showVerifyEmailDialog(BuildContext context) async {
  final bloc = context.read<ProfileBloc>();
  await showDialog<void>(
    context: context,
    builder: (_) => BlocProvider<ProfileBloc>.value(
      value: bloc,
      child: const _VerifyEmailDialog(),
    ),
  );
  if (bloc.state.pendingEmail != null) {
    bloc.add(const EmailChangeCancelled());
  }
}

class _VerifyEmailDialog extends StatefulWidget {
  const _VerifyEmailDialog();

  @override
  State<_VerifyEmailDialog> createState() => _VerifyEmailDialogState();
}

class _VerifyEmailDialogState extends State<_VerifyEmailDialog> {
  static const int _length = 4;
  String _code = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) =>
          previous.pendingEmail != null && current.pendingEmail == null,
      listener: (context, state) => Navigator.of(context).pop(),
      builder: (context, state) {
        final email = state.pendingEmail ?? '';
        final hasError = state.verifyError != null;

        return Dialog(
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.all(16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.verifyYourEmailTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  l10n.verifyNewEmailSubtitle(email),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    height: 1.33,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 16.h),
                OtpCodeInput(
                  boxSize: 40,
                  hasError: hasError,
                  onChanged: (code) => setState(() => _code = code),
                ),
                if (hasError) ...<Widget>[
                  SizedBox(height: 8.h),
                  Text(
                    state.verifyError!,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.sp, color: AppColors.error),
                  ),
                ],
                SizedBox(height: 16.h),
                Center(
                  child: SettingsPrimaryButton(
                    label: l10n.verifyButton,
                    isLoading: state.isSaving,
                    onPressed: _code.length == _length
                        ? () => context
                            .read<ProfileBloc>()
                            .add(VerifyEmailRequested(_code))
                        : null,
                  ),
                ),
                SizedBox(height: 12.h),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      '${l10n.didntReceiveCode} ',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    InkWell(
                      onTap: () => context
                          .read<ProfileBloc>()
                          .add(const ResendEmailCodeRequested()),
                      child: Text(
                        l10n.resendCodeLink,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
