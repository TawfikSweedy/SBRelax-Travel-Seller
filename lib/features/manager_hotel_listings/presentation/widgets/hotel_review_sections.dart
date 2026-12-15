import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/whatsapp_chat_button.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/tag_chip.dart';

/// Google Maps search for the pin, or the address when there's none.
Uri googleMapsUri(HotelListingDetailsEntity details) {
  final lat = details.latitude;
  final lng = details.longitude;
  final query = lat != null && lng != null
      ? '$lat,$lng'
      : '${details.address}, ${details.country}';
  return Uri.https('www.google.com', '/maps/search/', <String, String>{
    'api': '1',
    'query': query,
  });
}

/// Reference and submission date, with the status badge.
class HotelReviewHeader extends StatelessWidget {
  const HotelReviewHeader({required this.details, super.key});

  final HotelListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                details.reference,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                formatReviewDate(context, details.submittedAt),
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        HotelStatusBadge(status: details.status),
      ],
    );
  }
}

class HotelDescriptionSection extends StatelessWidget {
  const HotelDescriptionSection({required this.description, super.key});

  final String description;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: context.l10n.hotelDescriptionTitle,
      children: <Widget>[
        Text(
          description,
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.textDark,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class HotelLocationSection extends StatelessWidget {
  const HotelLocationSection({required this.details, super.key});

  final HotelListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lat = details.latitude;
    final lng = details.longitude;
    final coordinateStyle = TextStyle(
      fontSize: 12.sp,
      color: AppColors.textSecondary,
      height: 1.2,
    );

    return SectionCard(
      title: l10n.locationAddressTitle,
      children: <Widget>[
        Text(
          l10n.addressWithCountry(details.address, details.country),
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
        ),
        if (lat != null && lng != null)
          Wrap(
            spacing: 16.w,
            children: <Widget>[
              Text(
                l10n.latitudeValue(lat.toStringAsFixed(6)),
                style: coordinateStyle,
              ),
              Text(
                l10n.longitudeValue(lng.toStringAsFixed(6)),
                style: coordinateStyle,
              ),
            ],
          ),
        SizedBox(
          height: 34.h,
          child: OutlinedButton.icon(
            onPressed: () => openExternal(context, googleMapsUri(details)),
            icon: const SvgIcon(AssetPaths.managerPin14, size: 14),
            label: Text(l10n.openInGoogleMaps),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.secondary,
              side: const BorderSide(color: AppColors.secondary),
              textStyle: TextStyle(fontSize: 14.sp),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class HotelRoomsSection extends StatelessWidget {
  const HotelRoomsSection({required this.details, super.key});

  final HotelListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SectionCard(
      title: l10n.roomsCapacityTypesTitle,
      children: <Widget>[
        LabelValueRow(
          label: l10n.totalRoomsCountLabel,
          value: l10n.roomsLower(details.totalRooms),
        ),
        LabelValueRow(
          label: l10n.primaryRoomTypeLabel,
          value: details.primaryRoomType,
        ),
        Text(
          l10n.roomTypesPricingLabel,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        for (final room in details.roomTypes)
          _RoomTypeTile(room: room, currency: details.currency),
      ],
    );
  }
}

class _RoomTypeTile extends StatelessWidget {
  const _RoomTypeTile({required this.room, required this.currency});

  final HotelRoomTypeEntity room;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsetsDirectional.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.statTile,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: <Widget>[
          Flexible(
            child: Text(
              room.name,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                height: 1.2,
              ),
            ),
          ),
          if (room.isPrimary) ...<Widget>[
            SizedBox(width: 6.w),
            Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 6.w,
                vertical: 2.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                l10n.primaryTag,
                style: TextStyle(
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  height: 1.2,
                ),
              ),
            ),
          ],
          const Spacer(),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                formatPerNight(l10n, room.pricePerNight, currency),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.submitted,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const SvgIcon(AssetPaths.managerUsers11, size: 11),
                  SizedBox(width: 3.w),
                  Text(
                    l10n.guestsLower(room.maxGuests),
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.textSecondary,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HotelFacilitiesSection extends StatelessWidget {
  const HotelFacilitiesSection({required this.details, super.key});

  final HotelListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: context.l10n.facilitiesAndServicesTitle,
      children: <Widget>[
        Wrap(
          spacing: 6.w,
          runSpacing: 6.h,
          children: <Widget>[
            for (final name in details.featuredFacilities)
              TagChip(label: name, tone: TagChipTone.info),
            for (final name in details.facilities) TagChip(label: name),
          ],
        ),
      ],
    );
  }
}

class HotelOwnerSection extends StatelessWidget {
  const HotelOwnerSection({required this.details, super.key});

  final HotelListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final owner = details.owner;

    return SectionCard(
      title: l10n.ownerInformationTitle,
      children: <Widget>[
        LabelValueRow(label: l10n.fullNameColonLabel, value: owner.fullName),
        LabelValueRow(label: l10n.nationalityLabel, value: owner.nationality),
        LabelValueRow(
          label: l10n.emailColonLabel,
          value: owner.email,
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.phoneColonLabel,
          value: owner.phone,
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.proposedPriceLabel,
          value: l10n.amountWithCurrency(
            formatPrice(details.proposedPrice, details.currency),
            details.currency,
          ),
        ),
        LabelValueRow(
          label: l10n.registeredAccountLabel,
          value: l10n.accountWithEmail(owner.accountName, owner.accountEmail),
        ),
        WhatsAppChatButton(label: l10n.chatViaWhatsApp, phone: owner.phone),
      ],
    );
  }
}
