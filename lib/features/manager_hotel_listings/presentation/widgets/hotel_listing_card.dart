import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/quick_action_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';

/// A hotel waiting for (or past) an admin's publishing decision.
class HotelListingCard extends StatelessWidget {
  const HotelListingCard({
    required this.listing,
    required this.onReview,
    required this.onApprove,
    required this.onReject,
    super.key,
  });

  final HotelListingEntity listing;
  final VoidCallback onReview;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final h = listing;
    final note = h.statusNote;

    return ReviewCard(
      children: <Widget>[
        ReviewCardHeader(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: SizedBox(
              width: 52.w,
              height: 48.w,
              child: ListingImage(path: h.imageUrl, isLocalAsset: false),
            ),
          ),
          title: h.name,
          caption: <String>[
            l10n.roomsLower(h.roomsCount),
            if (h.primaryRoomType.isNotEmpty) h.primaryRoomType,
            if (h.highlights.isNotEmpty) h.highlights.join(', '),
          ].join(' · '),
          badge: HotelStatusBadge(status: h.status),
        ),
        LabelValueRow(
          label: l10n.locationLabel,
          value: '${h.city}, ${h.country}',
        ),
        _OwnerContactRow(
          label: l10n.ownerContactLabel,
          name: h.ownerName,
          phone: h.ownerPhone,
        ),
        LabelValueRow(
          label: l10n.dailyPriceLabel,
          value: formatPerNight(l10n, h.dailyPrice, h.currency),
        ),
        LabelValueRow(
          label: l10n.submittedLabel,
          value: formatReviewDate(context, h.submittedAt),
        ),
        if (note != null && note.isNotEmpty)
          Text(
            note,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        Row(
          children: <Widget>[
            Expanded(
              child: ReviewCardMainButton(
                label: l10n.reviewButton,
                onPressed: onReview,
              ),
            ),
            SizedBox(width: 8.w),
            QuickActionButton(
              action: QuickAction.approve,
              tooltip: l10n.approveAction,
              onTap: onApprove,
            ),
            SizedBox(width: 8.w),
            QuickActionButton(
              action: QuickAction.reject,
              tooltip: l10n.rejectAction,
              onTap: onReject,
            ),
          ],
        ),
      ],
    );
  }
}

/// Owner name over their phone, which always reads left-to-right.
class _OwnerContactRow extends StatelessWidget {
  const _OwnerContactRow({
    required this.label,
    required this.name,
    required this.phone,
  });

  final String label;
  final String name;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final valueStyle = TextStyle(
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.2,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(name, textAlign: TextAlign.end, style: valueStyle),
              SizedBox(height: 2.h),
              Text(phone, textDirection: TextDirection.ltr, style: valueStyle),
            ],
          ),
        ),
      ],
    );
  }
}
