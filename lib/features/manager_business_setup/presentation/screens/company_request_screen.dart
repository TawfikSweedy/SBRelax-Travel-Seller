import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/widgets/advisor_decision_section.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/widgets/company_info_sections.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/widgets/email_attachment_section.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/decision_action_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Business Setup – Manage Company Request".
///
/// Pops with `true` once the status is saved, so lists can refresh.
class CompanyRequestScreen extends StatelessWidget {
  const CompanyRequestScreen({required this.requestId, super.key});

  final String requestId;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return MultiBlocListener(
      listeners: <BlocListener<CompanyRequestBloc, CompanyRequestState>>[
        BlocListener<CompanyRequestBloc, CompanyRequestState>(
          listenWhen: (previous, current) =>
              previous.saveStatus != current.saveStatus,
          listener: (context, state) {
            if (state.saveStatus == ActionStatus.success) {
              _showMessage(context, l10n.statusSavedMessage);
              context.pop(true);
            } else if (state.saveStatus == ActionStatus.failure) {
              _showMessage(context, state.errorMessage ?? l10n.errorTitle);
            }
          },
        ),
        BlocListener<CompanyRequestBloc, CompanyRequestState>(
          listenWhen: (previous, current) =>
              previous.sendStatus != current.sendStatus,
          listener: (context, state) {
            if (state.sendStatus == ActionStatus.success) {
              _showMessage(context, l10n.attachmentSentMessage);
            } else if (state.sendStatus == ActionStatus.failure) {
              _showMessage(context, state.errorMessage ?? l10n.errorTitle);
            }
          },
        ),
      ],
      child: BlocBuilder<CompanyRequestBloc, CompanyRequestState>(
        buildWhen: (previous, current) =>
            previous.status != current.status ||
            previous.details != current.details ||
            previous.selectedStatus != current.selectedStatus ||
            previous.saveStatus != current.saveStatus,
        builder: (context, state) {
          final bloc = context.read<CompanyRequestBloc>();
          final details = state.details;

          return Scaffold(
            backgroundColor: AppColors.white,
            appBar: AppBar(
              leading: const AppBackButton(),
              titleSpacing: 0,
              title: Text(
                l10n.manageCompanyRequestTitle,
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
                    cancelLabel: l10n.closeButton,
                    confirmLabel: l10n.saveStatusButton,
                    isBusy: state.isSaving,
                    onCancel: () => context.pop(),
                    onConfirm: state.selectedStatus == null
                        ? null
                        : () => bloc.add(const CompanyStatusSaveRequested()),
                  ),
            body: switch (state.status) {
              CompanyRequestStatus.failure when details == null => ErrorView(
                  message: state.errorMessage ?? l10n.errorTitle,
                  onRetry: () => bloc.add(LoadCompanyRequest(requestId)),
                ),
              _ when details == null => const LoadingView(),
              _ => ListView(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            l10n.referenceLabel(details.reference),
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
                    for (final section in <Widget>[
                      DynamicFormSection(fields: details.dynamicFields),
                      CompanySetupSection(details: details),
                      CapitalDetailsSection(details: details),
                      AgentPricingSection(details: details),
                      PartnersSection(partners: details.partners),
                      CompanyDocumentsSection(
                        documents: details.documents,
                        // TODO(backend): open the file once documents
                        // have URLs.
                        onPreview: (_) => _showMessage(
                          context,
                          l10n.documentPreviewUnavailable,
                        ),
                      ),
                      AdvisorDecisionSection(
                        selected: state.selectedStatus,
                        initialNotes: details.advisorNotes,
                        onStatusSelected: (status) =>
                            bloc.add(CompanyStatusSelected(status)),
                        onNotesChanged: (notes) =>
                            bloc.add(AdvisorNotesChanged(notes)),
                      ),
                      const EmailAttachmentSection(),
                    ]) ...<Widget>[
                      SizedBox(height: 16.h),
                      section,
                    ],
                  ],
                ),
            },
          );
        },
      ),
    );
  }
}
