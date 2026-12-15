import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/widgets/manager_hero_header.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/widgets/pending_tasks_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/widgets/profit_summary.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/widgets/recent_flight_bookings_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/widgets/target_country_pill.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/widgets/target_country_sheet.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Home – Super Admin".
class ManagerHomeScreen extends StatelessWidget {
  const ManagerHomeScreen({required this.onOpenApprovals, super.key});

  /// Pending-task rows open the Approvals tab.
  final VoidCallback onOpenApprovals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocBuilder<ManagerHomeBloc, ManagerHomeState>(
        builder: (context, state) {
          final bloc = context.read<ManagerHomeBloc>();
          if (state is ManagerHomeError) {
            return ErrorView(
              message: state.message,
              onRetry: () => bloc.add(const LoadManagerHome()),
            );
          }
          if (state is! ManagerHomeLoaded) return const LoadingView();

          final overview = state.overview;
          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshManagerHome()),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  BlocBuilder<TargetCountryBloc, TargetCountryState>(
                    buildWhen: (previous, current) =>
                        previous.selected != current.selected,
                    builder: (context, country) => ManagerHeroHeader(
                      adminName: overview.adminName,
                      countryLabel: targetCountryLabel(context, country),
                      onRefresh: () => bloc.add(const RefreshManagerHome()),
                      onCountryTap: () => openTargetCountrySheet(context),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.w, 24.h, 16.w, 24.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        PendingTasksCard(
                          pendingEVisas: overview.pendingEVisas,
                          pendingCompanySetups: overview.pendingCompanySetups,
                          totalPending: overview.totalPending,
                          onEVisasTap: onOpenApprovals,
                          onCompanySetupsTap: onOpenApprovals,
                        ),
                        SizedBox(height: 24.h),
                        ProfitSummary(
                          todayProfitUsd: overview.todayProfitUsd,
                          monthProfitUsd: overview.monthProfitUsd,
                          totalSalesUsd: overview.totalSalesUsd,
                        ),
                        SizedBox(height: 24.h),
                        RecentFlightBookingsCard(
                          apiLabel: overview.flightApiLabel,
                          isApiActive: overview.isFlightApiActive,
                          bookings: overview.recentFlightBookings,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
