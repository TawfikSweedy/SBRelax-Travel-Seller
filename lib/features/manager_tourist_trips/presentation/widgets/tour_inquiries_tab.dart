import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tour_inquiry_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_places_tab.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

/// "Web Tour Bookings & Inquiries": stats, status chips and inquiries.
class TourInquiriesTabBody extends StatelessWidget {
  const TourInquiriesTabBody({
    required this.state,
    required this.onFilterChanged,
    required this.onStatusChanged,
    required this.onViewDetails,
    required this.onDelete,
    super.key,
  });

  final TouristTripsState state;
  final ValueChanged<TourInquiryStatus?> onFilterChanged;
  final void Function(TourInquiryEntity inquiry, TourInquiryStatus status)
      onStatusChanged;
  final ValueChanged<TourInquiryEntity> onViewDetails;
  final ValueChanged<TourInquiryEntity> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final all = state.inquiries!;
    final visible = state.visibleInquiries;
    final gap = SizedBox(height: 16.h);
    int count(TourInquiryStatus status) => state.inquiriesWith(status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        TripsTabSubtitle(l10n.tourInquiriesSubtitle),
        gap,
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statTotalRequests,
            value: all.length,
            color: AppColors.secondary,
          ),
          end: StatCountTile(
            label: l10n.statPendingReview,
            value: count(TourInquiryStatus.pending),
            color: AppColors.pending,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.requestStatusConfirmed,
            value: count(TourInquiryStatus.confirmed),
            color: AppColors.success,
          ),
          end: StatCountTile(
            label: l10n.statCompletedTours,
            value: count(TourInquiryStatus.completed),
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTile(
          label: l10n.statCancelledTours,
          value: count(TourInquiryStatus.cancelled),
          color: AppColors.error,
        ),
        gap,
        TripsChipWrap(
          chips: <SelectablePillChip>[
            SelectablePillChip(
              label: l10n.chipWithCount(l10n.filterAll, all.length),
              isSelected: state.inquiryFilter == null,
              onTap: () => onFilterChanged(null),
            ),
            for (final status in TourInquiryStatus.values)
              SelectablePillChip(
                label: l10n.chipWithCount(
                  inquiryStatusLabel(l10n, status),
                  count(status),
                ),
                isSelected: state.inquiryFilter == status,
                onTap: () => onFilterChanged(status),
              ),
          ],
        ),
        if (visible.isEmpty)
          const NothingToReviewText()
        else
          for (final inquiry in visible) ...<Widget>[
            gap,
            TourInquiryCard(
              inquiry: inquiry,
              isBusy: state.busyIds.contains(inquiry.id),
              onStatusChanged: (status) => onStatusChanged(inquiry, status),
              onViewDetails: () => onViewDetails(inquiry),
              onDelete: () => onDelete(inquiry),
            ),
          ],
      ],
    );
  }
}
