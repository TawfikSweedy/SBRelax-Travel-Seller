import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/open_car_form.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_event.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_state.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/widgets/agent_profile_card.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/widgets/fleet_summary_card.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/widgets/home_hero_header.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/widgets/home_stats_grid.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/widgets/portfolio_readiness_card.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/widgets/recent_hotel_listing_card.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/open_hotel_form.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_event.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.onNavigateToTab,
    super.key,
  });

  final ValueChanged<int> onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading || state is HomeInitial) {
            return const LoadingView();
          }
          if (state is HomeError) {
            return ErrorView(
              message: state.message,
              onRetry: () =>
                  context.read<HomeBloc>().add(const LoadHomeOverview()),
            );
          }
          if (state is HomeLoaded) {
            final overview = state.overview;

            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () async {
                context.read<HomeBloc>().add(const RefreshHomeOverview());
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    HomeHeroHeader(
                      firstName: overview.firstName,
                      isVerifiedPartner: overview.isVerifiedPartner,
                      onRefresh: () => context
                          .read<HomeBloc>()
                          .add(const RefreshHomeOverview()),
                      onAddHotel: () => openHotelForm(context),
                      onAddCar: () => openCarForm(context),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        16.w,
                        24.h,
                        16.w,
                        24.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          FleetSummaryCard(
                            summary: overview.carRentalSummary,
                            onManageCarRequests: () {
                              context.read<RequestsBloc>().add(
                                    const RequestsTabChanged(RequestKind.car),
                                  );
                              onNavigateToTab(3);
                            },
                          ),
                          SizedBox(height: 24.h),
                          HomeStatsGrid(stats: overview.stats),
                          SizedBox(height: 24.h),
                          AgentProfileCard(overview: overview),
                          SizedBox(height: 24.h),
                          PortfolioReadinessCard(
                            readiness: overview.portfolioReadiness,
                            onGoToManageHotels: () => onNavigateToTab(1),
                          ),
                          SizedBox(height: 24.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: <Widget>[
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      l10n.recentHotelListingsTitle,
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      l10n.recentHotelListingsSubtitle,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8.w),
                              GestureDetector(
                                onTap: () => onNavigateToTab(1),
                                child: Text(
                                  l10n.viewAllStays,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.secondary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          if (overview.recentListings.isEmpty)
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(
                                vertical: 24.h,
                              ),
                              child: Center(
                                child: Text(
                                  l10n.noRecentListings,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          else
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              clipBehavior: Clip.none,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List<Widget>.generate(
                                  overview.recentListings.length,
                                  (index) => Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: index <
                                              overview.recentListings.length - 1
                                          ? 12.w
                                          : 0,
                                    ),
                                    child: RecentHotelListingCard(
                                      listing: overview.recentListings[index],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
