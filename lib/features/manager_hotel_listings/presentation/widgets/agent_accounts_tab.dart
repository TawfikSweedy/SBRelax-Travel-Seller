import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/agent_application_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

/// Agent Accounts tab body: stats and the accounts awaiting review.
class AgentAccountsTab extends StatelessWidget {
  const AgentAccountsTab({
    required this.overview,
    required this.onOpen,
    super.key,
  });

  final AgentAccountsOverviewEntity overview;

  /// Opens the account; a decision preselects that option.
  final void Function(AgentAccountEntity account, AgentDecision? decision)
      onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final o = overview;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.agentAccountsSubtitle,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 16.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statNewApplications,
            value: o.newApplications,
            valueText: l10n.newCountValue(o.newApplications),
            color: AppColors.newRequest,
          ),
          end: StatCountTile(
            label: l10n.statApprovedActive,
            value: o.approvedActive,
            color: AppColors.success,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statRejectedApplications,
            value: o.rejected,
            color: AppColors.error,
          ),
          end: StatCountTile(
            label: l10n.statAllAccounts,
            value: o.total,
            color: AppColors.secondary,
          ),
        ),
        SizedBox(height: 16.h),
        TitleCountRow(
          title: l10n.pendingAgentApplicationsTitle,
          count: l10n.accountsCount(o.pendingAccounts.length),
        ),
        if (o.pendingAccounts.isEmpty)
          const NothingToReviewText()
        else
          for (final account in o.pendingAccounts) ...<Widget>[
            SizedBox(height: 16.h),
            AgentApplicationCard(
              account: account,
              onView: () => onOpen(account, null),
              onApprove: () => onOpen(account, AgentDecision.approve),
              onReject: () => onOpen(account, AgentDecision.reject),
            ),
          ],
      ],
    );
  }
}
