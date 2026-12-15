import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/quick_action_button.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// A new agent account waiting for an admin.
class AgentApplicationCard extends StatelessWidget {
  const AgentApplicationCard({
    required this.account,
    required this.onView,
    required this.onApprove,
    required this.onReject,
    super.key,
  });

  final AgentAccountEntity account;
  final VoidCallback onView;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  Future<void> _copyEmail(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.emailCopiedMessage;
    await Clipboard.setData(ClipboardData(text: account.email));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final a = account;
    final valueStyle = TextStyle(
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.2,
    );

    return ReviewCard(
      children: <Widget>[
        ReviewCardHeader(
          leading: Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(9.r),
            ),
            alignment: Alignment.center,
            child: const SvgIcon(AssetPaths.managerHotelIcon, size: 20),
          ),
          title: a.name,
          caption: a.companyName,
          badge: AgentStatusBadge(status: a.status),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.contactWhatsAppLabel,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
                height: 1.2,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    a.phone,
                    textDirection: TextDirection.ltr,
                    style: valueStyle,
                  ),
                  SizedBox(height: 2.h),
                  InkWell(
                    onTap: () => _copyEmail(context),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            a.email,
                            textDirection: TextDirection.ltr,
                            overflow: TextOverflow.ellipsis,
                            style: valueStyle,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Tooltip(
                          message: l10n.copyEmailTooltip,
                          child: const SvgIcon(
                            AssetPaths.managerDoc13,
                            size: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        LabelValueRow(
          label: l10n.emailVerificationLabel,
          value: a.emailVerified ? l10n.verifiedValue : l10n.unverifiedValue,
        ),
        LabelValueRow(
          label: l10n.registrationAuditLabel,
          value: formatReviewDate(context, a.registeredAt),
        ),
        Row(
          children: <Widget>[
            Expanded(
              child: ReviewCardMainButton(
                label: l10n.viewButton,
                onPressed: onView,
              ),
            ),
            SizedBox(width: 8.w),
            QuickActionButton(
              action: QuickAction.approve,
              tooltip: a.emailVerified
                  ? l10n.approveAction
                  : l10n.emailMustBeVerifiedHint,
              onTap: a.emailVerified ? onApprove : null,
            ),
            SizedBox(width: 8.w),
            QuickActionButton(
              action: QuickAction.reject,
              tooltip: l10n.rejectAction,
              onTap: onReject,
            ),
            SizedBox(width: 8.w),
            QuickActionButton(
              action: QuickAction.chat,
              tooltip: l10n.chatViaWhatsApp,
              onTap: () => openExternal(context, whatsAppUri(a.phone)),
            ),
          ],
        ),
      ],
    );
  }
}
