import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/segment_tab.dart';

/// "Tourist Places & Trips | Web Tour Bookings & Inquiries" switch.
class TouristTripsTabs extends StatelessWidget {
  const TouristTripsTabs({
    required this.selected,
    required this.placesCount,
    required this.inquiriesCount,
    required this.onChanged,
    super.key,
  });

  final TouristTripsTab selected;
  final int placesCount;
  final int inquiriesCount;
  final ValueChanged<TouristTripsTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget tab(TouristTripsTab tab, String label, int count) => Expanded(
          child: SegmentTab(
            label: label,
            tag: '$count',
            fontSize: 11,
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
            tab(TouristTripsTab.places, l10n.touristPlacesTab, placesCount),
            SizedBox(width: 4.w),
            tab(
              TouristTripsTab.inquiries,
              l10n.webTourBookingsTab,
              inquiriesCount,
            ),
          ],
        ),
      ),
    );
  }
}
