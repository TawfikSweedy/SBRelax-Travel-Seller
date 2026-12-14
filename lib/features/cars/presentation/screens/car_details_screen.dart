import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_state.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_labels.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_price_text.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/open_car_form.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/confirm_remove_dialog.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_details_widgets.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';

class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({required this.carId, super.key, this.partner});

  final String carId;
  final PartnerInfo? partner;

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final bloc = context.read<CarsBloc>();
    final confirmed = await showConfirmRemoveDialog(
      context,
      title: l10n.removeCarTitle,
      message: l10n.removeCarMessage,
    );
    if (confirmed) bloc.add(DeleteCarRequested(carId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<CarsBloc, CarsState>(
      // Leave once the car is gone (deleted here or elsewhere).
      listenWhen: (previous, current) =>
          previous.carById(carId) != null && current.carById(carId) == null,
      listener: (context, state) => Navigator.of(context).maybePop(),
      builder: (context, state) {
        final car = state.carById(carId);

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: ListingDetailsAppBar(
            deleteLabel: l10n.deleteCarButton,
            isDeleting: state.busyCarIds.contains(carId),
            showDelete: car != null,
            onDelete: () => _confirmDelete(context),
          ),
          body: car == null ? const SizedBox.shrink() : _DetailsBody(car: car),
          bottomNavigationBar: car == null
              ? null
              : DetailsBottomBar(
                  label: l10n.editListingButton,
                  onPressed: () =>
                      openCarForm(context, car: car, partner: partner),
                ),
        );
      },
    );
  }
}

class _DetailsBody extends StatelessWidget {
  const _DetailsBody({required this.car});

  final CarEntity car;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final mileage = car.mileageLimitKm;
    final logo = car.supplierLogoPath;

    final features = <FeatureItem>[
      if (car.hasAirConditioning)
        FeatureItem(
          label: l10n.airConditioningFeature,
          iconPath: AssetPaths.carFeatureAcIcon,
        ),
      FeatureItem(
        label: car.transmission.label(l10n),
        iconPath: AssetPaths.carFeatureTransmissionIcon,
      ),
      if (car.checkedBags > 0)
        FeatureItem(
          label: l10n.checkedBagsFeature(car.checkedBags),
          iconPath: AssetPaths.carFeatureBagsIcon,
        ),
      FeatureItem(
        label: car.fuelType.label(l10n),
        iconPath: AssetPaths.carFeatureFuelIcon,
      ),
      FeatureItem(
        label: mileage == null
            ? l10n.unlimitedMileageFeature
            : l10n.mileagePerRentalFeature(mileage),
        iconPath: AssetPaths.carFeatureMileageIcon,
      ),
    ];

    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
      children: <Widget>[
        ListingGallery(
          images: car.galleryImages.isNotEmpty
              ? car.galleryImages
              : <String>[car.imagePath],
          isLocalAsset: car.isLocalAsset,
        ),
        SizedBox(height: 12.h),
        Text(
          car.name,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: <Widget>[
            Expanded(
              child: CarPriceText(price: car.pricePerDayUsd, large: true),
            ),
            ListingRatingChip(rating: car.rating),
          ],
        ),
        SizedBox(height: 12.h),
        DetailsSectionCard(
          title: l10n.popularFacilitiesTitle,
          child: Wrap(spacing: 8.w, runSpacing: 8.h, children: features),
        ),
        SizedBox(height: 12.h),
        DetailsSectionCard(
          title: l10n.supplierInfoTitle,
          spacing: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const MapPreview(),
              SizedBox(height: 10.h),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      car.supplierName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (logo != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: SizedBox(
                        width: 40.w,
                        height: 18.w,
                        child: ListingImage(
                          path: logo,
                          isLocalAsset: car.isLocalAsset,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 10.h),
              AddressRow(address: car.address),
            ],
          ),
        ),
        if (car.description.isNotEmpty) ...<Widget>[
          SizedBox(height: 12.h),
          DetailsSectionCard(
            title: l10n.descriptionTitle,
            child: ExpandableText(text: car.description),
          ),
        ],
      ],
    );
  }
}
