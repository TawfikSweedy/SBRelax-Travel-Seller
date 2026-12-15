import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/admin_decision_section.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/agent_review_sections.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/decision_action_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Hotel Listings – Agent Account".
///
/// Pops with `true` once a decision is applied, so lists can refresh.
class AgentAccountReviewScreen extends StatelessWidget {
  const AgentAccountReviewScreen({
    required this.agentId,
    this.initialDecision,
    super.key,
  });

  final String agentId;
  final AgentDecision? initialDecision;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AgentAccountReviewBloc, AgentAccountReviewState>(
      listenWhen: (previous, current) =>
          previous.submitStatus != current.submitStatus,
      listener: (context, state) {
        switch (state.submitStatus) {
          case ReviewSubmitStatus.success:
            _showMessage(context, l10n.decisionAppliedMessage);
            context.pop(true);
          case ReviewSubmitStatus.failure:
            _showMessage(
              context,
              switch (state.decisionError) {
                AgentDecisionError.reasonRequired =>
                  l10n.rejectionReasonRequiredError,
                AgentDecisionError.emailNotVerified =>
                  l10n.emailNotVerifiedError,
                null => state.errorMessage ?? l10n.errorTitle,
              },
            );
          case ReviewSubmitStatus.idle:
          case ReviewSubmitStatus.submitting:
            break;
        }
      },
      builder: (context, state) {
        final bloc = context.read<AgentAccountReviewBloc>();
        final account = state.account;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            titleSpacing: 0,
            title: Text(
              l10n.agentAccountsTitle,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar: account == null
              ? null
              : DecisionActionBar(
                  confirmLabel: l10n.applyDecisionButton,
                  isBusy: state.isSubmitting,
                  onConfirm: state.selected == null
                      ? null
                      : () => bloc.add(const AgentDecisionSubmitted()),
                ),
          body: switch (state.status) {
            AgentReviewLoadStatus.failure when account == null => ErrorView(
                message: state.errorMessage ?? l10n.errorTitle,
                onRetry: () => bloc.add(
                  LoadAgentAccountReview(
                    agentId,
                    initialDecision: initialDecision,
                  ),
                ),
              ),
            _ when account == null => const LoadingView(),
            _ => ListView(
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                children: <Widget>[
                  AgentProfileHeader(account: account),
                  SizedBox(height: 16.h),
                  AgentInfoSection(account: account),
                  SizedBox(height: 16.h),
                  AdminDecisionSection<AgentDecision>(
                    options: <DecisionOption<AgentDecision>>[
                      DecisionOption<AgentDecision>(
                        value: AgentDecision.approve,
                        label: l10n.decisionApproveActivate,
                        description: l10n.decisionApproveActivateHint,
                      ),
                      DecisionOption<AgentDecision>(
                        value: AgentDecision.suspend,
                        label: l10n.decisionSuspendAccount,
                        description: l10n.decisionSuspendAccountHint,
                      ),
                      DecisionOption<AgentDecision>(
                        value: AgentDecision.returnUnderReview,
                        label: l10n.decisionReturnUnderReview,
                        description: l10n.decisionReturnUnderReviewHint,
                      ),
                      DecisionOption<AgentDecision>(
                        value: AgentDecision.reject,
                        label: l10n.decisionRejectApplication,
                        description: l10n.decisionRejectApplicationHint,
                      ),
                    ],
                    selected: state.selected,
                    notesLabel: l10n.adminNotesRequiredLabel,
                    initialNotes: account.adminNotes,
                    notesError:
                        state.decisionError == AgentDecisionError.reasonRequired
                            ? l10n.rejectionReasonRequiredError
                            : null,
                    onSelected: (decision) =>
                        bloc.add(AgentDecisionSelected(decision)),
                    onNotesChanged: (notes) =>
                        bloc.add(AgentNotesChanged(notes)),
                  ),
                ],
              ),
          },
        );
      },
    );
  }
}
