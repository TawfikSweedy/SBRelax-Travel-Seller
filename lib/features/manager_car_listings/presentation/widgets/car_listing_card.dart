import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_stacked_value_row.dart';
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
        LabelStackedValueRow(
          label: l10n.agentLabel,
          value: c.agentCompany,
          subValue: c.agentEmail,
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
