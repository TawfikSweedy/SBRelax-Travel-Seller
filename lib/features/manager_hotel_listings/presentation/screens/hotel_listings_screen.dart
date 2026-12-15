import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/agent_accounts_tab.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listings_tab.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listings_tabs.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Hotel Listings": agent accounts and hotel applications.
class HotelListingsScreen extends StatelessWidget {
  const HotelListingsScreen({super.key});

  Future<void> _openAgent(
    BuildContext context,
    AgentAccountEntity account,
    AgentDecision? decision,
  ) async {
    final bloc = context.read<HotelListingsBloc>();
    final changed = await context.pushNamed<bool>(
      AppRouter.managerAgentAccountRouteName,
      extra: AgentAccountPassArgs(
        agentId: account.id,
        initialDecision: decision,
      ),
    );
    if (changed ?? false) bloc.add(const RefreshHotelListings());
  }

  Future<void> _openHotel(
    BuildContext context,
    HotelListingEntity listing,
    HotelDecision? decision,
  ) async {
    final bloc = context.read<HotelListingsBloc>();
    final changed = await context.pushNamed<bool>(
      AppRouter.managerHotelReviewRouteName,
      extra: HotelReviewPassArgs(
        hotelId: listing.id,
        initialDecision: decision,
      ),
    );
    if (changed ?? false) bloc.add(const RefreshHotelListings());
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
          l10n.moduleHotelListings,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<HotelListingsBloc, HotelListingsState>(
        builder: (context, state) {
          final bloc = context.read<HotelListingsBloc>();
          final agents = state.agents;
          final hotels = state.hotels;
          if (agents == null || hotels == null) {
            return state.status == HotelListingsLoadStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => bloc.add(const LoadHotelListings()),
                  )
                : const LoadingView();
          }

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshHotelListings()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              children: <Widget>[
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: CountryFilterPill(
                    label: l10n.allCountries,
                    // TODO(design): open the "Target Country" sheet.
                    onTap: () {},
                  ),
                ),
                SizedBox(height: 16.h),
                HotelListingsTabs(
                  selected: state.tab,
                  agentsCount: agents.total,
                  hotelsCount: hotels.total,
                  onChanged: (tab) => bloc.add(HotelListingsTabChanged(tab)),
                ),
                SizedBox(height: 16.h),
                switch (state.tab) {
                  HotelListingsTab.agentAccounts => AgentAccountsTab(
                      overview: agents,
                      onOpen: (account, decision) =>
                          _openAgent(context, account, decision),
                    ),
                  HotelListingsTab.hotelListings => HotelListingsTabBody(
                      overview: hotels,
                      visibleListings: state.visibleListings,
                      filter: state.filter,
                      onFilterChanged: (status) =>
                          bloc.add(HotelListingsFilterChanged(status)),
                      onOpen: (listing, decision) =>
                          _openHotel(context, listing, decision),
                    ),
                },
              ],
            ),
          );
        },
      ),
    );
  }
}
