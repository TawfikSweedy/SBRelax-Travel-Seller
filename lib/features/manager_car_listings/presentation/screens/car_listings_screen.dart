import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listing_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listings_header.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_search_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';

/// Manager App "Car Listings – Car listing requests".
class CarListingsScreen extends StatefulWidget {
  const CarListingsScreen({super.key});

  @override
  State<CarListingsScreen> createState() => _CarListingsScreenState();
}

class _CarListingsScreenState extends State<CarListingsScreen> {
  final TextEditingController _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _openReview(CarListingEntity listing) async {
    final bloc = context.read<CarListingsBloc>();
    final changed = await context.pushNamed<bool>(
      AppRouter.managerCarReviewRouteName,
      extra: CarReviewPassArgs(carId: listing.id),
    );
    if (changed ?? false) bloc.add(const RefreshCarListings());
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
          l10n.moduleCarListings,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<CarListingsBloc, CarListingsState>(
        builder: (context, state) {
          final bloc = context.read<CarListingsBloc>();
          if (state.listings == null) {
            return state.status == CarListingsLoadStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => bloc.add(const LoadCarListings()),
                  )
                : const LoadingView();
          }
          final visible = state.visibleListings;
          final chips = <(CarListingStatus?, String)>[
            (null, l10n.filterAllStatuses),
            for (final status in CarListingStatus.values)
              (status, carStatusLabel(l10n, status)),
          ];

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshCarListings()),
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
                const CarListingsHeader(),
                SizedBox(height: 16.h),
                ListingSearchField(
                  controller: _search,
                  hint: l10n.carSearchHint,
                  onChanged: (query) =>
                      bloc.add(CarListingsSearchChanged(query)),
                ),
                SizedBox(height: 16.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: <Widget>[
                    for (final (status, label) in chips)
                      SelectablePillChip(
                        label: label,
                        isSelected: state.filter == status,
                        onTap: () => bloc.add(CarListingsFilterChanged(status)),
                      ),
                  ],
                ),
                if (visible.isEmpty)
                  const NothingToReviewText()
                else
                  for (final listing in visible) ...<Widget>[
                    SizedBox(height: 16.h),
                    CarListingCard(
                      listing: listing,
                      onReview: () => _openReview(listing),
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
