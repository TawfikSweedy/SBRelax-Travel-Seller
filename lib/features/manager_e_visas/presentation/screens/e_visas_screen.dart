import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_status_chips.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/widgets/e_visas_stats.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/filter_sort_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "E-Visas – Visa Applications".
class EVisasScreen extends StatelessWidget {
  const EVisasScreen({super.key});

  Future<void> _openReview(BuildContext context, String id) async {
    final bloc = context.read<EVisasBloc>();
    final changed = await context.pushNamed<bool>(
      AppRouter.managerEVisaReviewRouteName,
      extra: EVisaReviewPassArgs(applicationId: id),
    );
    if (changed ?? false) bloc.add(const RefreshEVisas());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: const AppBackButton(),
        titleSpacing: 0,
        title: Text(
          l10n.moduleEVisas,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<EVisasBloc, EVisasState>(
        builder: (context, state) {
          final bloc = context.read<EVisasBloc>();
          final overview = state.overview;
          if (state.status == EVisasStatus.failure && overview == null) {
            return ErrorView(
              message: state.errorMessage ?? l10n.errorTitle,
              onRetry: () => bloc.add(const LoadEVisas()),
            );
          }
          if (overview == null) return const LoadingView();

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshEVisas()),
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
                EVisasStats(overview: overview),
                SizedBox(height: 20.h),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.eVisaApplicationsTitle,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    FilterSortButton(
                      // TODO(design): open the filter & sort sheet.
                      onTap: () {},
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                ApprovalStatusChips(
                  selected: state.filter,
                  onSelected: (status) =>
                      bloc.add(EVisasStatusFilterChanged(status)),
                ),
                for (final application in state.visibleApplications) ...[
                  SizedBox(height: 16.h),
                  ApprovalApplicationCard(
                    application: application,
                    onAction: () => _openReview(context, application.id),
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
