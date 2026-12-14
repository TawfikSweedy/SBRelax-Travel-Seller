import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_state.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotel_portfolio_card.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotel_status_style.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/dashed_empty_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_search_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/status_filter_chips.dart';

/// "Manage Hotel Portfolio" tab content (without the segmented control).
class HotelPortfolioView extends StatelessWidget {
  const HotelPortfolioView({
    required this.state,
    required this.searchController,
    required this.onAddHotel,
    required this.onEditHotel,
    required this.onViewDetails,
    super.key,
  });

  final HotelsState state;
  final TextEditingController searchController;
  final VoidCallback onAddHotel;
  final ValueChanged<HotelEntity> onEditHotel;
  final ValueChanged<HotelEntity> onViewDetails;

  static const List<HotelStatus> _filterOrder = <HotelStatus>[
    HotelStatus.approved,
    HotelStatus.underReview,
    HotelStatus.submitted,
    HotelStatus.rejected,
    HotelStatus.archived,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<HotelsBloc>();
    final hotels = state.filteredHotels;
    final hasAnyHotel = state.hotels.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // The empty design drops the intro text and top button: the empty
        // card carries the "Add New Hotel" call to action instead.
        if (hasAnyHotel) ...<Widget>[
          Text(
            l10n.hotelsPortfolioSubtitle,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 16.h),
          AddListingButton(
            label: l10n.addNewHotelButton,
            onPressed: onAddHotel,
          ),
          SizedBox(height: 16.h),
        ],
        ListingSearchField(
          controller: searchController,
          hint: l10n.hotelsSearchHint,
          onChanged: (query) => bloc.add(HotelsSearchChanged(query)),
        ),
        SizedBox(height: 16.h),
        StatusFilterChips<HotelStatus>(
          options: <StatusFilterOption<HotelStatus>>[
            StatusFilterOption<HotelStatus>(value: null, label: l10n.filterAll),
            for (final status in _filterOrder)
              StatusFilterOption<HotelStatus>(
                value: status,
                label: status.label(l10n),
              ),
          ],
          selected: state.statusFilter,
          countFor: state.countFor,
          onSelected: (status) => bloc.add(HotelsStatusFilterChanged(status)),
        ),
        SizedBox(height: 16.h),
        if (!hasAnyHotel)
          DashedEmptyState(
            iconPath: AssetPaths.hotelsEmptyIcon,
            title: l10n.noHotelsTitle,
            message: l10n.noHotelsMessage,
            actionLabel: l10n.addNewHotelButton,
            onAction: onAddHotel,
          )
        else if (hotels.isEmpty)
          DashedEmptyState(
            iconPath: AssetPaths.hotelsEmptyIcon,
            title: l10n.noMatchingHotelsTitle,
            message: l10n.noMatchingHotelsMessage,
          )
        else
          for (final hotel in hotels) ...<Widget>[
            HotelPortfolioCard(
              hotel: hotel,
              isBusy: state.busyHotelIds.contains(hotel.id),
              onEdit: () => onEditHotel(hotel),
              onViewDetails: () => onViewDetails(hotel),
              onRestore: () => bloc.add(RestoreHotelRequested(hotel.id)),
            ),
            if (hotel != hotels.last) SizedBox(height: 16.h),
          ],
      ],
    );
  }
}
