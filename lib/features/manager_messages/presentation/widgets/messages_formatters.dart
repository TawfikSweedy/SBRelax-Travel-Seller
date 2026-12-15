import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';

String _locale(BuildContext context) =>
    Localizations.localeOf(context).toLanguageTag();

/// "12/9/2026"; "—" when there's no date.
String formatMessageDate(BuildContext context, DateTime? date) =>
    date == null ? '—' : DateFormat.yMd(_locale(context)).format(date);

/// "12/9/2026, 9:02:11 AM"; "—" when there's no date.
String formatMessageDateTime(BuildContext context, DateTime? date) {
  if (date == null) return '—';
  final locale = _locale(context);
  return context.l10n.messageDateTime(
    DateFormat.yMd(locale).format(date),
    DateFormat.jms(locale).format(date),
  );
}

/// Purple "Unread" or gray "Read" pill.
class MessageReadBadge extends StatelessWidget {
  const MessageReadBadge({required this.isRead, super.key});

  final bool isRead;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return isRead
        ? DotBadge(
            label: l10n.filterRead,
            color: AppColors.textSecondary,
            background: AppColors.neutralBadge,
          )
        : DotBadge(
            label: l10n.filterUnread,
            color: AppColors.newRequest,
            background: AppColors.newRequestLight,
          );
  }
}
