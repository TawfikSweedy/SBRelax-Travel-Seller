import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listing_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

/// Hotel Listings tab body: stats, status chips and the listing cards.
class HotelListingsTabBody extends StatelessWidget {
  const HotelListingsTabBody({
    required this.overview,
    required this.visibleListings,
    required this.filter,
    required this.onFilterChanged,
    required this.onOpen,
    super.key,
  });

  final HotelListingsOverviewEntity overview;
  final List<HotelListingEntity> visibleListings;
  final HotelListingStatus? filter;
  final ValueChanged<HotelListingStatus?> onFilterChanged;

  /// Opens the review; a decision preselects that option.
  final void Function(HotelListingEntity listing, HotelDecision? decision)
      onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final o = overview;
    final chips = <(HotelListingStatus?, String)>[
      (null, l10n.filterAll),
      (HotelListingStatus.newSubmission, l10n.hotelStatusNew),
      (HotelListingStatus.underReview, l10n.filterInReview),
      (HotelListingStatus.approved, l10n.approvalApproved),
      (HotelListingStatus.rejected, l10n.approvalRejected),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.hotelListingsSubtitle,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 16.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statTotalListings,
            value: o.total,
            color: AppColors.secondary,
          ),
          end: StatCountTile(
            label: l10n.statNewSubmissions,
            value: o.newSubmissions,
            color: AppColors.newRequest,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.approvalUnderReview,
            value: o.underReview,
            color: AppColors.pending,
          ),
          end: StatCountTile(
            label: l10n.approvalApproved,
            value: o.approved,
            color: AppColors.success,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTile(
          label: l10n.approvalRejected,
          value: o.rejected,
          color: AppColors.error,
        ),
        SizedBox(height: 16.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: <Widget>[
            for (final (status, label) in chips)
              SelectablePillChip(
                label: label,
                isSelected: filter == status,
                onTap: () => onFilterChanged(status),
              ),
          ],
        ),
        SizedBox(height: 16.h),
        TitleCountRow(
          title: l10n.hotelListingApplicationsTitle,
          count: l10n.itemsCount(visibleListings.length),
        ),
        if (visibleListings.isEmpty)
          const NothingToReviewText()
        else
          for (final listing in visibleListings) ...<Widget>[
            SizedBox(height: 16.h),
            HotelListingCard(
              listing: listing,
              onReview: () => onOpen(listing, null),
              onApprove: () => onOpen(listing, HotelDecision.approvePublish),
              onReject: () => onOpen(listing, HotelDecision.reject),
            ),
          ],
      ],
    );
  }
}
