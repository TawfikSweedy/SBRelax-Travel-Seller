import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/widgets/application_documents.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/widgets/digital_passport_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/widgets/review_decision_section.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/widgets/travel_contact_details.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/decision_action_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "E-Visa – Application Review Center".
///
/// Pops with `true` once a decision is applied, so lists can refresh.
class EVisaReviewScreen extends StatelessWidget {
  const EVisaReviewScreen({required this.applicationId, super.key});

  final String applicationId;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<EVisaReviewBloc, EVisaReviewState>(
      listenWhen: (previous, current) =>
          previous.decisionStatus != current.decisionStatus,
      listener: (context, state) {
        switch (state.decisionStatus) {
          case DecisionStatus.success:
            _showMessage(context, l10n.decisionAppliedMessage);
            context.pop(true);
          case DecisionStatus.failure:
            _showMessage(context, state.errorMessage ?? l10n.errorTitle);
          case DecisionStatus.idle:
          case DecisionStatus.submitting:
            break;
        }
      },
      builder: (context, state) {
        final bloc = context.read<EVisaReviewBloc>();
        final details = state.details;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            titleSpacing: 0,
            title: Text(
              l10n.applicationReviewCenterTitle,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar: details == null
              ? null
              : DecisionActionBar(
                  cancelLabel: l10n.cancelButton,
                  confirmLabel: l10n.applyDecisionButton,
                  isBusy: state.isSubmitting,
                  onCancel: () => context.pop(),
                  onConfirm: state.selectedStatus == null
                      ? null
                      : () => bloc.add(const ReviewDecisionSubmitted()),
                ),
          body: switch (state.status) {
            EVisaReviewStatus.failure when details == null => ErrorView(
                message: state.errorMessage ?? l10n.errorTitle,
                onRetry: () => bloc.add(LoadEVisaReview(applicationId)),
              ),
            _ when details == null => const LoadingView(),
            _ => ListView(
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          '#${details.reference}',
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                            height: 1.2,
                          ),
                        ),
                      ),
                      ApprovalStatusBadge(status: details.status),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  DigitalPassportCard(details: details),
                  SizedBox(height: 16.h),
                  TravelContactDetails(details: details),
                  SizedBox(height: 16.h),
                  ApplicationDocuments(
                    documents: details.documents,
                    // TODO(backend): open the file once documents have URLs.
                    onPreview: (_) =>
                        _showMessage(context, l10n.documentPreviewUnavailable),
                  ),
                  SizedBox(height: 16.h),
                  ReviewDecisionSection(
                    selected: state.selectedStatus,
                    initialNotes: details.reviewerNotes,
                    onStatusSelected: (status) =>
                        bloc.add(ReviewStatusSelected(status)),
                    onNotesChanged: (notes) =>
                        bloc.add(ReviewNotesChanged(notes)),
                  ),
                ],
              ),
          },
        );
      },
    );
  }
}
