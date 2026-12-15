import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/whatsapp_chat_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// Up to two initials, e.g. "JM" for "Joseph Mrema".
String initialsOf(String name) => name
    .trim()
    .split(RegExp(r'\s+'))
    .where((part) => part.isNotEmpty)
    .take(2)
    .map((part) => part[0].toUpperCase())
    .join();

/// Avatar, name, company and registration date with the status badge.
class AgentProfileHeader extends StatelessWidget {
  const AgentProfileHeader({required this.account, super.key});

  final AgentAccountEntity account;

  @override
  Widget build(BuildContext context) {
    final a = account;

    return Container(
      padding: EdgeInsetsDirectional.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48.w,
            height: 48.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Text(
              initialsOf(a.name),
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                height: 1.2,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  a.name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  a.companyName,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.l10n.registeredOn(
                    formatReviewDate(context, a.registeredAt),
                  ),
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          AgentStatusBadge(status: a.status),
        ],
      ),
    );
  }
}

class AgentInfoSection extends StatelessWidget {
  const AgentInfoSection({required this.account, super.key});

  final AgentAccountEntity account;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final a = account;

    return SectionCard(
      title: l10n.personalAgencyInfoTitle,
      children: <Widget>[
        LabelValueRow(label: l10n.agentNameLabel, value: a.name),
        LabelValueRow(label: l10n.companyNameColonLabel, value: a.companyName),
        LabelValueRow(
          label: l10n.emailAddressColonLabel,
          value: a.email,
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.phoneNumberColonLabel,
          value: a.phone,
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.emailVerificationColonLabel,
          value: a.emailVerified ? l10n.verifiedValue : l10n.notVerifiedValue,
          valueColor: a.emailVerified ? AppColors.success : AppColors.pending,
        ),
        LabelValueRow(
          label: l10n.accountIdLabel,
          value: a.id,
          forceLtrValue: true,
        ),
        WhatsAppChatButton(
          label: l10n.chatWithAgentWhatsApp,
          phone: a.phone,
        ),
      ],
    );
  }
}
