import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_state.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/open_hotel_form.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/confirm_remove_dialog.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_details_widgets.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';

class HotelDetailsScreen extends StatelessWidget {
  const HotelDetailsScreen({required this.hotelId, super.key, this.partner});

  final String hotelId;
  final PartnerInfo? partner;

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final bloc = context.read<HotelsBloc>();
    final confirmed = await showConfirmRemoveDialog(
      context,
      title: l10n.removeHotelTitle,
      message: l10n.removeHotelMessage,
    );
    if (confirmed) bloc.add(DeleteHotelRequested(hotelId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<HotelsBloc, HotelsState>(
      // Leave once the hotel is gone (deleted here or elsewhere).
      listenWhen: (previous, current) =>
          previous.hotelById(hotelId) != null &&
          current.hotelById(hotelId) == null,
      listener: (context, state) => Navigator.of(context).maybePop(),
      builder: (context, state) {
        final hotel = state.hotelById(hotelId);

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: ListingDetailsAppBar(
            deleteLabel: l10n.deleteHotelButton,
            isDeleting: state.busyHotelIds.contains(hotelId),
            showDelete: hotel != null,
            onDelete: () => _confirmDelete(context),
          ),
          body: hotel == null
              ? const SizedBox.shrink()
              : _DetailsBody(hotel: hotel),
          bottomNavigationBar: hotel == null
              ? null
              : DetailsBottomBar(
                  label: l10n.editListingButton,
                  onPressed: () => openHotelForm(
                    context,
                    hotel: hotel,
                    partner: partner,
                  ),
                ),
        );
      },
    );
  }
}

class _DetailsBody extends StatelessWidget {
  const _DetailsBody({required this.hotel});

  final HotelEntity hotel;

  String get _title {
    final parts = hotel.location.split('·');
    final country = parts.length > 1 ? parts.last.trim() : '';
    return country.isEmpty ? hotel.name : '${hotel.name} ($country)';
  }

  /// Icon for the facilities the design covers; null for anything else.
  static String? _facilityIcon(String id) => switch (id) {
        HotelFacilityIds.outdoorPool ||
        HotelFacilityIds.privatePool ||
        'indoor_pool' ||
        'heated_pool' ||
        'children_pool' =>
          AssetPaths.facilityPoolIcon,
        HotelFacilityIds.beachfront => AssetPaths.facilityBeachIcon,
        HotelFacilityIds.privateBeachArea =>
          AssetPaths.facilityPrivateBeachIcon,
        'smoking_rooms' => AssetPaths.facilitySmokingIcon,
        'cafe' => AssetPaths.facilityCoffeeIcon,
        'bar' => AssetPaths.facilityBarIcon,
        'free_wifi' => AssetPaths.facilityInternetIcon,
        'spa_wellness' => AssetPaths.facilitySpaIcon,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;

    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
      children: <Widget>[
        ListingGallery(
          images: hotel.galleryImages.isNotEmpty
              ? hotel.galleryImages
              : <String>[hotel.imagePath],
          isLocalAsset: hotel.isLocalAsset,
        ),
        SizedBox(height: 12.h),
        Text(
          _title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.priceAccent,
                  ),
                  children: <InlineSpan>[
                    TextSpan(
                      text: '\$${formatListingPrice(hotel.priceUsd)}',
                      style: TextStyle(fontSize: 18.sp),
                    ),
                    TextSpan(
                      text: l10n.perNightSuffix,
                      style: TextStyle(fontSize: 14.sp),
                    ),
                  ],
                ),
              ),
            ),
            ListingRatingChip(rating: hotel.rating),
          ],
        ),
        if (hotel.facilities.isNotEmpty) ...<Widget>[
          SizedBox(height: 12.h),
          DetailsSectionCard(
            title: l10n.popularFacilitiesTitle,
            child: Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: <Widget>[
                for (final facility in hotel.facilities)
                  FeatureItem(
                    // Unknown ids are names sent by the server: show as is.
                    label: HotelCatalog.facility(facility)?.label(language) ??
                        facility,
                    iconPath: _facilityIcon(facility),
                  ),
              ],
            ),
          ),
        ],
        SizedBox(height: 12.h),
        DetailsSectionCard(
          title: l10n.locationTitle,
          spacing: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const MapPreview(),
              SizedBox(height: 10.h),
              AddressRow(address: hotel.address),
            ],
          ),
        ),
        if (hotel.description.isNotEmpty) ...<Widget>[
          SizedBox(height: 12.h),
          DetailsSectionCard(
            title: l10n.descriptionTitle,
            child: ExpandableText(text: hotel.description),
          ),
        ],
      ],
    );
  }
}
