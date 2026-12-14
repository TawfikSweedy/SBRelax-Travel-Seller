import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_labels.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_price_text.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';

class CarFleetCard extends StatelessWidget {
  const CarFleetCard({
    required this.car,
    required this.onEdit,
    required this.onViewDetails,
    required this.onRestore,
    super.key,
    this.isBusy = false,
  });

  final CarEntity car;
  final VoidCallback onEdit;
  final VoidCallback onViewDetails;
  final VoidCallback onRestore;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListingCard(
      imagePath: car.imagePath,
      isLocalAsset: car.isLocalAsset,
      statusLabel: car.status.label(l10n),
      statusColor: car.status.color,
      titleIconPath: AssetPaths.carsCarIcon,
      title: car.name,
      location: car.location,
      referenceCode: car.referenceCode,
      metrics: <ListingMetric>[
        ListingMetric(
          iconPath: AssetPaths.carsKeyIcon,
          value: car.transmission.label(l10n),
          iconSize: 13,
        ),
        ListingMetric(
          iconPath: AssetPaths.carsUsersIcon,
          value: l10n.seatsCount(car.seats),
          iconSize: 13,
        ),
        ListingMetric(
          iconPath: AssetPaths.carsFuelIcon,
          value: car.fuelType.label(l10n),
          iconSize: 13,
        ),
      ],
      price: CarPriceText(price: car.pricePerDayUsd),
      isArchived: car.status == CarStatus.archived,
      isBusy: isBusy,
      adminNote: car.adminNote,
      onEdit: onEdit,
      onViewDetails: onViewDetails,
      onRestore: onRestore,
    );
  }
}
