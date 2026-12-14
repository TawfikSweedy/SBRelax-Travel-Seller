import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_buttons.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/verify_email_dialog.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

/// Shows the account's email and phone; Edit makes them editable.
/// A new email has to be confirmed with a code before it's saved.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _isEditing = false;

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _startEditing(SellerProfile profile) {
    _emailController.text = profile.email;
    _phoneController.text = profile.phone;
    setState(() => _isEditing = true);
  }

  void _save(SellerProfile profile) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    if (email == profile.email && phone == profile.phone) {
      setState(() => _isEditing = false);
      _showMessage(context.l10n.profileUnchangedMessage);
      return;
    }
    FocusScope.of(context).unfocus();
    context
        .read<ProfileBloc>()
        .add(SaveContactRequested(email: email, phone: phone));
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _onStateChanged(BuildContext context, ProfileState state) {
    final l10n = context.l10n;
    switch (state.feedback) {
      case ProfileFeedback.contactSaved:
        setState(() => _isEditing = false);
        _showMessage(l10n.profileSavedMessage);
      case ProfileFeedback.emailVerified:
        setState(() => _isEditing = false);
        _showMessage(l10n.emailVerifiedMessage);
      case ProfileFeedback.codeResent:
        _showMessage(l10n.codeResentMessage);
      case ProfileFeedback.passwordChanged:
      case ProfileFeedback.messageSent:
      case ProfileFeedback.signedOut:
      case null:
        break;
    }
    if (state.error != null) _showMessage(state.error!);
  }

  String? _validateEmail(String? value) {
    final l10n = context.l10n;
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return l10n.requiredField;
    if (!trimmed.contains('@') || !trimmed.contains('.')) {
      return l10n.invalidEmailError;
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final l10n = context.l10n;
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return l10n.requiredField;
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7 || !RegExp(r'^\+?[0-9 ()-]+$').hasMatch(trimmed)) {
      return l10n.phoneInvalidError;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return MultiBlocListener(
      listeners: <BlocListener<ProfileBloc, ProfileState>>[
        BlocListener<ProfileBloc, ProfileState>(
          listenWhen: (previous, current) =>
              current.feedback != null || current.error != null,
          listener: _onStateChanged,
        ),
        BlocListener<ProfileBloc, ProfileState>(
          listenWhen: (previous, current) =>
              previous.pendingEmail == null && current.pendingEmail != null,
          listener: (context, state) => showVerifyEmailDialog(context),
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: WizardAppBar(
          title: l10n.profileTitle,
          onBack: () => Navigator.of(context).maybePop(),
        ),
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            final profile = state.profile;
            if (profile == null) {
              if (state.status == ProfileLoadStatus.failure) {
                return ErrorView(
                  message: l10n.profileLoadError,
                  onRetry: () =>
                      context.read<ProfileBloc>().add(const LoadProfile()),
                );
              }
              return const LoadingView();
            }

            return SafeArea(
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
                            l10n.accountInfoTitle,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          _ProfileField(
                            label: l10n.emailLabel,
                            value: profile.email,
                            controller: _emailController,
                            isEditing: _isEditing,
                            keyboardType: TextInputType.emailAddress,
                            validator: _validateEmail,
                          ),
                          SizedBox(height: 16.h),
                          _ProfileField(
                            label: l10n.phoneLabel,
                            value: profile.phone,
                            controller: _phoneController,
                            isEditing: _isEditing,
                            keyboardType: TextInputType.phone,
                            validator: _validatePhone,
                            isLtr: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(bottom: 16.h),
                    child: SettingsPrimaryButton(
                      label: _isEditing ? l10n.saveButton : l10n.editButton,
                      isLoading: state.isSaving,
                      onPressed: _isEditing
                          ? () => _save(profile)
                          : () => _startEditing(profile),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Label over a 40-high box: plain text when viewing, a field when editing.
class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.label,
    required this.value,
    required this.controller,
    required this.isEditing,
    required this.validator,
    this.keyboardType,
    this.isLtr = false,
  });

  final String label;
  final String value;
  final TextEditingController controller;
  final bool isEditing;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;

  /// Phone numbers read left to right in Arabic too.
  final bool isLtr;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(fontSize: 14.sp, color: AppColors.textDark);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: const BorderSide(color: AppColors.border),
    );
    final align = isLtr && Directionality.of(context) == TextDirection.rtl
        ? TextAlign.end
        : TextAlign.start;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text.rich(
          TextSpan(
            text: label,
            children: <InlineSpan>[
              if (isEditing)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: AppColors.error),
                ),
            ],
          ),
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
        SizedBox(height: 4.h),
        if (isEditing)
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            textAlign: align,
            textDirection: isLtr ? TextDirection.ltr : null,
            style: textStyle,
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: AppColors.white,
              contentPadding: EdgeInsetsDirectional.symmetric(
                horizontal: 12.w,
                vertical: 10.h,
              ),
              border: border,
              enabledBorder: border,
              focusedBorder: border.copyWith(
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
              errorBorder: border.copyWith(
                borderSide: const BorderSide(color: AppColors.error),
              ),
              focusedErrorBorder: border.copyWith(
                borderSide: const BorderSide(
                  color: AppColors.error,
                  width: 1.5,
                ),
              ),
            ),
          )
        else
          Container(
            width: double.infinity,
            constraints: BoxConstraints(minHeight: 40.h),
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              value.isEmpty ? '—' : value,
              textAlign: align,
              textDirection: isLtr ? TextDirection.ltr : null,
              style: textStyle,
            ),
          ),
      ],
    );
  }
}
