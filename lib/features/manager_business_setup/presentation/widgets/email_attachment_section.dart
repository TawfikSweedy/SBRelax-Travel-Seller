import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/widgets/company_request_texts.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/bordered_text_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/labeled_input.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

typedef AttachmentPicker = Future<EmailAttachment?> Function();

Future<EmailAttachment?> pickEmailAttachment() async {
  final files = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: EmailAttachment.allowedExtensions,
  );
  if (files.isEmpty) return null;
  final file = files.first;
  final path = file.path;
  if (path == null) return null;
  return EmailAttachment(
    path: path,
    name: file.name,
    sizeBytes: await file.xFile.length(),
  );
}

String? _attachmentErrorText(AppLocalizations l10n, AttachmentError? error) =>
    switch (error) {
      AttachmentError.missing => l10n.attachmentRequiredError,
      AttachmentError.tooLarge => l10n.attachmentTooLargeError,
      AttachmentError.unsupportedType => l10n.attachmentTypeError,
      null => null,
    };

/// Emails a file (PDF or image, up to 5MB) to the customer.
class EmailAttachmentSection extends StatefulWidget {
  const EmailAttachmentSection({
    this.pick = pickEmailAttachment,
    super.key,
  });

  final AttachmentPicker pick;

  @override
  State<EmailAttachmentSection> createState() => _EmailAttachmentSectionState();
}

class _EmailAttachmentSectionState extends State<EmailAttachmentSection> {
  final TextEditingController _subject = TextEditingController();
  final TextEditingController _message = TextEditingController();

  @override
  void dispose() {
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final bloc = context.read<CompanyRequestBloc>();
    final file = await widget.pick();
    if (file != null) bloc.add(EmailAttachmentPicked(file));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<CompanyRequestBloc>();

    return BlocConsumer<CompanyRequestBloc, CompanyRequestState>(
      listenWhen: (previous, current) =>
          previous.sendStatus != current.sendStatus &&
          current.sendStatus == ActionStatus.success,
      listener: (context, state) {
        _subject.clear();
        _message.clear();
      },
      buildWhen: (previous, current) =>
          previous.attachment != current.attachment ||
          previous.attachmentError != current.attachmentError ||
          previous.sendStatus != current.sendStatus,
      builder: (context, state) {
        final error = _attachmentErrorText(l10n, state.attachmentError);

        return SectionCard(
          title: l10n.emailAttachmentTitle,
          children: <Widget>[
            HelperText(l10n.emailAttachmentHint),
            LabeledInput(
              label: l10n.attachmentLabel,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _AttachmentField(
                    fileName: state.attachment?.name,
                    hasError: error != null,
                    onTap: state.isSending ? null : _pick,
                    onRemove: state.attachment == null || state.isSending
                        ? null
                        : () => bloc.add(const EmailAttachmentRemoved()),
                  ),
                  if (error != null) ...<Widget>[
                    SizedBox(height: 4.h),
                    HelperText(error, color: AppColors.error),
                  ],
                ],
              ),
            ),
            LabeledInput(
              label: l10n.emailSubjectLabel,
              child: BorderedTextField(
                controller: _subject,
                onChanged: (v) => bloc.add(EmailSubjectChanged(v)),
                label: l10n.emailSubjectLabel,
                textInputAction: TextInputAction.next,
              ),
            ),
            LabeledInput(
              label: l10n.customerMessageLabel,
              child: BorderedTextField(
                controller: _message,
                onChanged: (v) => bloc.add(EmailMessageChanged(v)),
                height: 72,
                label: l10n.customerMessageLabel,
              ),
            ),
            OutlinedButton(
              onPressed: state.isSending
                  ? null
                  : () => bloc.add(const EmailAttachmentSendRequested()),
              style: OutlinedButton.styleFrom(
                minimumSize: Size.fromHeight(36.h),
                foregroundColor: AppColors.secondary,
                side: const BorderSide(color: AppColors.secondary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                textStyle: TextStyle(fontSize: 14.sp),
              ),
              child: state.isSending
                  ? SizedBox(
                      width: 16.w,
                      height: 16.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.secondary,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const SvgIcon(
                          AssetPaths.managerMailIcon,
                          size: 14,
                          color: AppColors.secondary,
                        ),
                        SizedBox(width: 8.w),
                        Flexible(child: Text(l10n.sendAttachmentButton)),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _AttachmentField extends StatelessWidget {
  const _AttachmentField({
    required this.fileName,
    required this.hasError,
    required this.onTap,
    required this.onRemove,
  });

  final String? fileName;
  final bool hasError;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);
    final name = fileName;

    return Semantics(
      button: true,
      label: context.l10n.attachmentLabel,
      value: name,
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: hasError ? AppColors.error : AppColors.border,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Container(
            height: 40.h,
            padding: EdgeInsetsDirectional.only(start: 12.w, end: 4.w),
            child: Row(
              children: <Widget>[
                const SvgIcon(
                  AssetPaths.reqDoc18,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    name ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textDark,
                      height: 1.2,
                    ),
                  ),
                ),
                if (onRemove != null)
                  IconButton(
                    onPressed: onRemove,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18.w,
                      color: AppColors.textSecondary,
                    ),
                    tooltip:
                        MaterialLocalizations.of(context).deleteButtonTooltip,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
