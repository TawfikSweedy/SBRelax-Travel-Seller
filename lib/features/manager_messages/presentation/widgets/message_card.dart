import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/widgets/messages_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// One incoming message: sender, subject, date, preview and actions.
class MessageCard extends StatelessWidget {
  const MessageCard({
    required this.message,
    required this.onView,
    required this.onMarkRead,
    this.isMarking = false,
    super.key,
  });

  final InboxMessageEntity message;
  final VoidCallback onView;
  final VoidCallback onMarkRead;

  /// Disables "Mark Read" while its call runs.
  final bool isMarking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final m = message;
    final view =
        ReviewCardMainButton(label: l10n.viewButton, onPressed: onView);

    return ReviewCard(
      children: <Widget>[
        ReviewCardHeader(
          leading: Container(
            width: 40.w,
            height: 40.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.successLight,
              borderRadius: BorderRadius.circular(8.89.r),
            ),
            child: const SvgIcon(
              AssetPaths.managerMsgIcon,
              size: 20,
              color: AppColors.success,
            ),
          ),
          title: m.senderName,
          caption: m.senderEmail,
          badge: MessageReadBadge(isRead: m.isRead),
        ),
        LabelValueRow(label: l10n.subjectLabel, value: m.subject),
        LabelValueRow(
          label: l10n.dateLabel,
          value: formatMessageDate(context, m.sentAt),
        ),
        Text(
          m.preview,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textDirection: Bidi.detectRtlDirectionality(m.preview)
              ? TextDirection.rtl
              : TextDirection.ltr,
          textAlign: TextAlign.start,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textDark,
            height: 1.4,
          ),
        ),
        if (m.isRead)
          view
        else
          Row(
            children: <Widget>[
              Expanded(child: view),
              SizedBox(width: 8.w),
              Expanded(
                child: ReviewCardMainButton(
                  label: l10n.markReadButton,
                  outlined: true,
                  onPressed: isMarking ? null : onMarkRead,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
