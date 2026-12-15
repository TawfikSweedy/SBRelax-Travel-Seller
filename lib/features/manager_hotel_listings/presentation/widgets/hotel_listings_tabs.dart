import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/segment_tab.dart';

/// "Agent Accounts | Hotel Listings" switch with a count on each side.
class HotelListingsTabs extends StatelessWidget {
  const HotelListingsTabs({
    required this.selected,
    required this.agentsCount,
    required this.hotelsCount,
    required this.onChanged,
    super.key,
  });

  final HotelListingsTab selected;
  final int agentsCount;
  final int hotelsCount;
  final ValueChanged<HotelListingsTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget tab(HotelListingsTab tab, String label, int count) => Expanded(
          child: SegmentTab(
            label: label,
            tag: '$count',
            fontSize: 13,
            isSelected: selected == tab,
            onTap: () => onChanged(tab),
          ),
        );

    return Container(
      padding: EdgeInsetsDirectional.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.segmentTrack,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            tab(
              HotelListingsTab.agentAccounts,
              l10n.agentAccountsTitle,
              agentsCount,
            ),
            SizedBox(width: 4.w),
            tab(
              HotelListingsTab.hotelListings,
              l10n.moduleHotelListings,
              hotelsCount,
            ),
          ],
        ),
      ),
    );
  }
}
