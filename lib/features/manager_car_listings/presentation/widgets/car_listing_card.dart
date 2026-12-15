import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';

/// A car waiting for (or past) an admin's publishing decision.
class CarListingCard extends StatelessWidget {
  const CarListingCard({
    required this.listing,
    required this.onReview,
    super.key,
  });

  final CarListingEntity listing;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = listing;

    return ReviewCard(
      children: <Widget>[
        ReviewCardHeader(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: SizedBox(
              width: 52.w,
              height: 48.w,
              child: ListingImage(path: c.imageUrl, isLocalAsset: false),
            ),
          ),
          title: c.title,
          titleMaxLines: 2,
          caption: c.reference,
          badge: CarStatusBadge(status: c.status),
        ),
        _AgentRow(
          label: l10n.agentLabel,
          company: c.agentCompany,
          email: c.agentEmail,
        ),
        LabelValueRow(
          label: l10n.locationLabel,
          value: <String>[c.city, c.country]
              .where((part) => part.isNotEmpty)
              .join(', '),
        ),
        LabelValueRow(
          label: l10n.priceLabel,
          value: formatCarAmount(c.dailyPrice, c.currency),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.dateLabel,
          value: formatCarDate(context, c.submittedAt),
        ),
        ReviewCardMainButton(label: l10n.reviewButton, onPressed: onReview),
      ],
    );
  }
}

/// Agent company over their email, which always reads left-to-right.
class _AgentRow extends StatelessWidget {
  const _AgentRow({
    required this.label,
    required this.company,
    required this.email,
  });

  final String label;
  final String company;
  final String email;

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
              Text(company, textAlign: TextAlign.end, style: valueStyle),
              SizedBox(height: 2.h),
              Text(email, textDirection: TextDirection.ltr, style: valueStyle),
            ],
          ),
        ),
      ],
    );
  }
}
