import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotel_status_style.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';

class HotelPortfolioCard extends StatelessWidget {
  const HotelPortfolioCard({
    required this.hotel,
    required this.onEdit,
    required this.onViewDetails,
    required this.onRestore,
    super.key,
    this.isBusy = false,
  });

  final HotelEntity hotel;
  final VoidCallback onEdit;
  final VoidCallback onViewDetails;
  final VoidCallback onRestore;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListingCard(
      imagePath: hotel.imagePath,
      isLocalAsset: hotel.isLocalAsset,
      statusLabel: hotel.status.label(l10n),
      statusColor: hotel.status.color,
      titleIconPath: AssetPaths.hotelsHotelIcon,
      title: hotel.name,
      location: hotel.location,
      referenceCode: hotel.referenceCode,
      metrics: <ListingMetric>[
        ListingMetric(
          iconPath: AssetPaths.hotelsEyeIcon,
          value: hotel.viewsCount.toString(),
        ),
        ListingMetric(
          iconPath: AssetPaths.hotelsMsgIcon,
          value: hotel.messagesCount.toString(),
        ),
        ListingMetric(
          iconPath: AssetPaths.hotelsStarIcon,
          value: hotel.rating.toStringAsFixed(1),
        ),
      ],
      price: Text(
        l10n.priceUsd(formatListingPrice(hotel.priceUsd)),
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          height: 1.2,
          color: AppColors.secondary,
        ),
      ),
      isArchived: hotel.status == HotelStatus.archived,
      isBusy: isBusy,
      adminNote: hotel.adminNote,
      onEdit: onEdit,
      onViewDetails: onViewDetails,
      onRestore: onRestore,
    );
  }
}
