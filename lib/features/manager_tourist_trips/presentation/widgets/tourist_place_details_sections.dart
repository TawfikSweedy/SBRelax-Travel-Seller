import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi, NumberFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/tag_chip.dart';

TextDirection _directionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

/// Google Maps search for the place's pin, or its address without one.
Uri placeMapsUri(TouristPlaceDetailsEntity details) {
  final lat = details.latitude;
  final lng = details.longitude;
  return Uri.https('www.google.com', '/maps/search/', <String, String>{
    'api': '1',
    'query': lat != null && lng != null ? '$lat,$lng' : details.address,
  });
}

class _SmallTag extends StatelessWidget {
  const _SmallTag({
    required this.label,
    required this.background,
    required this.color,
  });

  final String label;
  final Color background;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
          color: color,
          height: 1.2,
        ),
      ),
    );
  }
}

/// Cover photo, tags, name, location and rating.
class PlaceHeroSection extends StatelessWidget {
  const PlaceHeroSection({required this.details, super.key});

  final TouristPlaceDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = details.place;
    final rating = details.rating;
    final caption = TextStyle(
      fontSize: 12.sp,
      color: AppColors.textSecondary,
      height: 1.2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: SizedBox(
            height: 210.h,
            width: double.infinity,
            child: ListingImage(path: p.imageUrl, isLocalAsset: false),
          ),
        ),
        SizedBox(height: 16.h),
        Wrap(
          spacing: 6.w,
          runSpacing: 6.h,
          children: <Widget>[
            if (p.isFeatured)
              _SmallTag(
                label: l10n.featuredChip,
                background: AppColors.amberLight,
                color: AppColors.amberText,
              ),
            _SmallTag(
              label: placeCategoryTag(l10n, p.category),
              background: AppColors.slateTag,
              color: AppColors.textSecondary,
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Text(
          p.name,
          textDirection: _directionOf(p.name),
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 6.h),
        Row(
          children: <Widget>[
            const SvgIcon(
              AssetPaths.managerPin14,
              size: 14,
              color: AppColors.textSecondary,
            ),
            SizedBox(width: 4.w),
            Flexible(child: Text('${p.country} • ${p.city}', style: caption)),
          ],
        ),
        if (rating != null) ...<Widget>[
          SizedBox(height: 6.h),
          Row(
            children: <Widget>[
              const SvgIcon(
                AssetPaths.homeStarIcon,
                size: 14,
                color: AppColors.featured,
              ),
              SizedBox(width: 4.w),
              Text(
                NumberFormat('0.0', 'en').format(rating),
                style: caption.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                l10n.reviewsCountLabel(details.reviewsCount),
                style: caption,
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value, this.suffix});

  final String label;
  final String value;
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    final suffix = this.suffix;

    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
          SizedBox(height: 3.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondary,
                    height: 1.2,
                  ),
                ),
              ),
              if (suffix != null) ...<Widget>[
                SizedBox(width: 4.w),
                Text(
                  suffix,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Price, visiting hours, duration and best time, two a row.
class PlaceInfoGrid extends StatelessWidget {
  const PlaceInfoGrid({required this.details, super.key});

  final TouristPlaceDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = details.place;

    Widget row(Widget start, Widget end) => IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(child: start),
              SizedBox(width: 8.w),
              Expanded(child: end),
            ],
          ),
        );

    return Column(
      children: <Widget>[
        row(
          _InfoTile(
            label: l10n.standardTicketPriceLabel,
            value: p.isFree
                ? l10n.freeEntryValue
                : formatTourSymbolPrice(p.ticketPrice, p.currency),
            suffix: p.isFree ? null : l10n.perPersonSuffix(p.currency),
          ),
          _InfoTile(label: l10n.visitingHoursLabel, value: p.visitingHours),
        ),
        SizedBox(height: 8.h),
        row(
          _InfoTile(label: l10n.suggestedDurationLabel, value: p.duration),
          _InfoTile(
            label: l10n.bestTimeToVisitLabel,
            value: details.bestTimeToVisit,
          ),
        ),
      ],
    );
  }
}

/// About, location and amenities cards.
class PlaceInfoSections extends StatelessWidget {
  const PlaceInfoSections({required this.details, super.key});

  final TouristPlaceDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = details;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (d.description.isNotEmpty) ...<Widget>[
          SectionCard(
            title: l10n.aboutDestinationTitle,
            children: <Widget>[
              Text(
                d.description,
                textDirection: _directionOf(d.description),
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textDark,
                  height: 1.5,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
        ],
        SectionCard(
          title: l10n.locationAddressTitle,
          children: <Widget>[
            if (d.address.isNotEmpty)
              Text(
                d.address,
                textDirection: _directionOf(d.address),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
            SizedBox(
              height: 34.h,
              child: OutlinedButton.icon(
                onPressed: () => openExternal(context, placeMapsUri(d)),
                icon: const SvgIcon(
                  AssetPaths.managerPin14,
                  size: 14,
                  color: AppColors.secondary,
                ),
                label: Text(
                  l10n.openInGoogleMapsButton,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.secondary),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.secondary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (d.amenities.isNotEmpty) ...<Widget>[
          SizedBox(height: 16.h),
          SectionCard(
            title: l10n.amenitiesHighlightsTitle,
            children: <Widget>[
              Wrap(
                spacing: 6.w,
                runSpacing: 6.h,
                children: <Widget>[
                  for (final amenity in d.amenities)
                    TagChip(label: amenity, tone: TagChipTone.mint),
                ],
              ),
            ],
          ),
        ],
      ],
    );
  }
}
