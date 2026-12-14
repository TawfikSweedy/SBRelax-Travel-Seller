import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/support_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

/// "Send Us a Message" form; name, email and message are required.
class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Start from the seller's own details; they can still change them.
    final profile = context.read<ProfileBloc>().state.profile;
    if (profile != null) {
      _nameController.text = profile.fullName;
      _emailController.text = profile.email;
      _phoneController.text = profile.phone;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? context.l10n.requiredField : null;

  String? _validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return context.l10n.requiredField;
    if (!trimmed.contains('@') || !trimmed.contains('.')) {
      return context.l10n.invalidEmailError;
    }
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<ProfileBloc>().add(
          ContactMessageSubmitted(
            ContactMessage(
              name: _nameController.text.trim(),
              email: _emailController.text.trim(),
              phone: _phoneController.text.trim(),
              subject: _subjectController.text.trim(),
              message: _messageController.text.trim(),
            ),
          ),
        );
  }

  void _onStateChanged(BuildContext context, ProfileState state) {
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (state.feedback == ProfileFeedback.messageSent) {
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.messageSentMessage)),
      );
      Navigator.of(context).pop();
    } else if (state.error != null) {
      messenger.showSnackBar(SnackBar(content: Text(state.error!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final highlights = <(String, Color?, String, String)>[
      (
        AssetPaths.moreContactSupport23,
        null,
        l10n.contactSupportTitle,
        l10n.contactSupportBody,
      ),
      (
        AssetPaths.moreContactFlash23,
        null,
        l10n.contactQuickTitle,
        l10n.contactQuickBody,
      ),
      (
        AssetPaths.reqShield16,
        AppColors.primary,
        l10n.contactTrustTitle,
        l10n.contactTrustBody,
      ),
    ];

    return BlocListener<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) =>
          current.feedback == ProfileFeedback.messageSent ||
          current.error != null,
      listener: _onStateChanged,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: WizardAppBar(
          title: l10n.contactUsTitle,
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
                        l10n.sendMessageTitle,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      SupportInfoCard(
                        children: <Widget>[
                          for (var i = 0;
                              i < highlights.length;
                              i++) ...<Widget>[
                            if (i > 0)
                              const Divider(
                                height: 1,
                                thickness: 1,
                                color: AppColors.border,
                              ),
                            _Highlight(
                              icon: highlights[i].$1,
                              iconColor: highlights[i].$2,
                              title: highlights[i].$3,
                              body: highlights[i].$4,
                            ),
                          ],
                        ],
                      ),
                      SizedBox(height: 8.h),
                      AuthTextField(
                        controller: _nameController,
                        label: l10n.yourNameLabel,
                        hint: l10n.yourNameHint,
                        isRequired: true,
                        textInputAction: TextInputAction.next,
                        validator: _required,
                      ),
                      SizedBox(height: 8.h),
                      AuthTextField(
                        controller: _emailController,
                        label: l10n.yourEmailLabel,
                        hint: l10n.yourEmailHint,
                        isRequired: true,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: _validateEmail,
                      ),
                      SizedBox(height: 8.h),
                      AuthTextField(
                        controller: _phoneController,
                        label: l10n.yourPhoneLabel,
                        hint: l10n.yourPhoneHint,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                      ),
                      SizedBox(height: 8.h),
                      AuthTextField(
                        controller: _subjectController,
                        label: l10n.subjectLabel,
                        hint: l10n.subjectHint,
                        textInputAction: TextInputAction.next,
                      ),
                      SizedBox(height: 8.h),
                      AuthTextField(
                        controller: _messageController,
                        label: l10n.yourMessageLabel,
                        hint: l10n.yourMessageHint,
                        isRequired: true,
                        maxLines: 8,
                        keyboardType: TextInputType.multiline,
                        textInputAction: TextInputAction.newline,
                        validator: _required,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 16.h, top: 8.h),
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  buildWhen: (previous, current) =>
                      previous.isSaving != current.isSaving,
                  builder: (context, state) => SettingsPrimaryButton(
                    label: l10n.sendButton,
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

class _Highlight extends StatelessWidget {
  const _Highlight({
    required this.icon,
    required this.title,
    required this.body,
    this.iconColor,
  });

  final String icon;
  final Color? iconColor;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SvgIcon(icon, size: 23, color: iconColor),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                body,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
