import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/widgets/messages_formatters.dart';

TextDirection _directionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final (i, child) in children.indexed) ...<Widget>[
            if (i > 0) SizedBox(height: 12.h),
            child,
          ],
        ],
      ),
    );
  }
}

/// Small gray caps label over a bold value.
class _StackedField extends StatelessWidget {
  const _StackedField({
    required this.label,
    required this.value,
    this.ltr = false,
  });

  final String label;
  final String value;

  /// For emails and phones, which read left-to-right everywhere; other
  /// values keep their own script's direction.
  final bool ltr;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 3.h),
        // Align keeps an LTR value at the start in RTL layouts too.
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            value,
            textDirection: ltr ? TextDirection.ltr : _directionOf(value),
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

/// Sender, email, phone, sent date and subject.
class MessageInfoSection extends StatelessWidget {
  const MessageInfoSection({required this.message, super.key});

  final InboxMessageEntity message;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final m = message;
    final phone = m.senderPhone;

    return _InfoCard(
      children: <Widget>[
        _StackedField(label: l10n.senderCaps, value: m.senderName),
        _StackedField(label: l10n.emailCaps, value: m.senderEmail, ltr: true),
        if (phone != null)
          _StackedField(label: l10n.phoneCaps, value: phone, ltr: true),
        _StackedField(
          label: l10n.sentDateCaps,
          value: formatMessageDateTime(context, m.sentAt),
        ),
        _StackedField(label: l10n.subjectCaps, value: m.subject),
      ],
    );
  }
}

/// "MESSAGE CONTENT" and the full message, line breaks kept.
class MessageContentSection extends StatelessWidget {
  const MessageContentSection({required this.body, super.key});

  final String body;

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      children: <Widget>[
        Text(
          context.l10n.messageContentCaps,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
        // Like a mail app, a message reads in its own direction: an English
        // message stays left-aligned in the Arabic UI.
        Text(
          body,
          textDirection: _directionOf(body),
          textAlign: TextAlign.start,
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.textDark,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
