import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/place_status_toggle.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/trip_action_button.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/trip_label_rows.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';

TextDirection _directionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

/// One place in the directory, with its active switch and actions.
class TouristPlaceCard extends StatelessWidget {
  const TouristPlaceCard({
    required this.place,
    required this.isBusy,
    required this.onActiveChanged,
    required this.onView,
    required this.onDelete,
    super.key,
  });

  final TouristPlaceEntity place;

  /// Disables the switch and "Delete Place" while a change is saved.
  final bool isBusy;
  final ValueChanged<bool> onActiveChanged;
  final VoidCallback onView;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = place;
    final localName = p.localName;

    return ReviewCard(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: SizedBox(
                width: 52.w,
                height: 48.w,
                child: ListingImage(path: p.imageUrl, isLocalAsset: false),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    p.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textDirection: _directionOf(p.name),
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondary,
                      height: 1.2,
                    ),
                  ),
                  if (localName != null) ...<Widget>[
                    SizedBox(height: 2.h),
                    Text(
                      localName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: _directionOf(localName),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.textSecondary,
                        height: 1.2,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 8.w),
            PlaceStatusToggle(
              isActive: p.isActive,
              onChanged: isBusy ? null : onActiveChanged,
            ),
          ],
        ),
        LabelValueRow(
          label: l10n.countryCityLabel,
          value: '${p.country} · ${p.city}',
        ),
        LabelValueRow(
          label: l10n.placeCategoryLabel,
          value: placeCategoryLabel(l10n, p.category),
        ),
        LabelValueRow(
          label: l10n.ticketPriceLabel,
          value: formatPlacePrice(l10n, p),
          forceLtrValue: !p.isFree,
        ),
        LabelLinesRow(
          label: l10n.visitingHoursLabel,
          lines: <ValueLine>[
            (text: p.visitingHours, ltr: false),
            if (p.duration.isNotEmpty)
              (text: l10n.durationLine(p.duration), ltr: false),
          ],
        ),
        TripActionRow(
          buttons: <TripActionButton>[
            TripActionButton(
              label: l10n.viewButton,
              kind: TripActionKind.primary,
              onPressed: onView,
            ),
            TripActionButton(
              label: l10n.deletePlaceButton,
              kind: TripActionKind.danger,
              onPressed: isBusy ? null : onDelete,
            ),
          ],
        ),
      ],
    );
  }
}
