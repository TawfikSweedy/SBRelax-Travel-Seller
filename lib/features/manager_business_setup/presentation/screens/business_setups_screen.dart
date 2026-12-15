import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_status_chips.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/filter_sort_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Business Setup – Formation Requests".
class BusinessSetupsScreen extends StatelessWidget {
  const BusinessSetupsScreen({super.key});

  Future<void> _openRequest(BuildContext context, String id) async {
    final bloc = context.read<BusinessSetupsBloc>();
    final changed = await context.pushNamed<bool>(
      AppRouter.managerCompanyRequestRouteName,
      extra: CompanyRequestPassArgs(requestId: id),
    );
    if (changed ?? false) bloc.add(const RefreshBusinessSetups());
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
          l10n.moduleBusinessSetup,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<BusinessSetupsBloc, BusinessSetupsState>(
        builder: (context, state) {
          final bloc = context.read<BusinessSetupsBloc>();
          final overview = state.overview;
          if (state.status == BusinessSetupsStatus.failure &&
              overview == null) {
            return ErrorView(
              message: state.errorMessage ?? l10n.errorTitle,
              onRetry: () => bloc.add(const LoadBusinessSetups()),
            );
          }
          if (overview == null) return const LoadingView();

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshBusinessSetups()),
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
                  l10n.activeBusinessSetupRequests,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.totalRequestsCount(overview.totalRequests),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 16.h),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FilterSortButton(
                    // TODO(design): open the filter & sort sheet.
                    onTap: () {},
                  ),
                ),
                SizedBox(height: 16.h),
                ApprovalStatusChips(
                  selected: state.filter,
                  onSelected: (status) =>
                      bloc.add(BusinessSetupsStatusFilterChanged(status)),
                ),
                for (final request in state.visibleRequests) ...[
                  SizedBox(height: 16.h),
                  ApprovalApplicationCard(
                    application: request,
                    onAction: () => _openRequest(context, request.id),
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
