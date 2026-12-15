import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_kind_chips.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approvals_stats.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Approvals – Pending Tasks".
class ManagerApprovalsScreen extends StatelessWidget {
  const ManagerApprovalsScreen({super.key});

  Future<void> _openApplication(
    BuildContext context,
    ApprovalApplicationEntity application,
  ) async {
    final bloc = context.read<ManagerApprovalsBloc>();
    final changed = application.kind == ApprovalKind.eVisa
        ? await context.pushNamed<bool>(
            AppRouter.managerEVisaReviewRouteName,
            extra: EVisaReviewPassArgs(applicationId: application.id),
          )
        : await context.pushNamed<bool>(
            AppRouter.managerCompanyRequestRouteName,
            extra: CompanyRequestPassArgs(requestId: application.id),
          );
    if (changed ?? false) bloc.add(const RefreshManagerApprovals());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          l10n.tabApprovals,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<ManagerApprovalsBloc, ManagerApprovalsState>(
        builder: (context, state) {
          final bloc = context.read<ManagerApprovalsBloc>();
          final overview = state.overview;
          if (state.status == ManagerApprovalsStatus.failure &&
              overview == null) {
            return ErrorView(
              message: state.errorMessage ?? l10n.errorTitle,
              onRetry: () => bloc.add(const LoadManagerApprovals()),
            );
          }
          if (overview == null) return const LoadingView();

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshManagerApprovals()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              children: <Widget>[
                CountryFilterPill(
                  label: l10n.allCountries,
                  // TODO(design): open the "Target Country" sheet.
                  onTap: () {},
                ),
                SizedBox(height: 16.h),
                Text(
                  l10n.pendingTasksTitle,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  l10n.pendingTasksMessage,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 16.h),
                ApprovalsStats(
                  pendingEVisas: overview.pendingEVisas,
                  pendingCompanySetups: overview.pendingCompanySetups,
                  totalPending: overview.totalPending,
                ),
                SizedBox(height: 16.h),
                ApprovalKindChips(
                  selected: state.filter,
                  onSelected: (kind) => bloc.add(ApprovalsFilterChanged(kind)),
                ),
                for (final application in state.visibleApplications) ...[
                  SizedBox(height: 16.h),
                  ApprovalApplicationCard(
                    application: application,
                    onAction: () => _openApplication(context, application),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
