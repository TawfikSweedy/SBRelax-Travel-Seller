import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/tag_chip.dart';

TextDirection _directionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

/// Every section of the inquiry, top to bottom.
class TourInquirySections extends StatelessWidget {
  const TourInquirySections({required this.details, super.key});

  final TourInquiryDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final i = details.inquiry;
    final notes = details.notes;
    final gap = SizedBox(height: 16.h);
    final place = <String>[i.country, i.city].where((s) => s.isNotEmpty);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          '#${i.reference}',
          textDirection: TextDirection.ltr,
          textAlign: Directionality.of(context) == TextDirection.rtl
              ? TextAlign.right
              : TextAlign.left,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
        gap,
        SectionCard(
          title: l10n.customerInformationTitle,
          children: <Widget>[
            LabelValueRow(label: l10n.nameColonLabel, value: i.customerName),
            LabelValueRow(
              label: l10n.phoneColonLabel,
              value: i.customerPhone,
              forceLtrValue: true,
            ),
            LabelValueRow(
              label: l10n.emailColonLabel,
              value: i.customerEmail,
              forceLtrValue: true,
            ),
            LabelValueRow(
              label: l10n.submittedAtColonLabel,
              value: formatInquiryDateTime(context, i.submittedAt),
            ),
          ],
        ),
        gap,
        SectionCard(
          title: l10n.destinationScheduleTitle,
          children: <Widget>[
            LabelValueRow(
              label: l10n.attractionColonLabel,
              value: i.attractionName,
            ),
            LabelValueRow(
              label: l10n.countryCityColonLabel,
              value: place.join(' - '),
            ),
            LabelValueRow(
              label: l10n.departureDateColonLabel,
              value: formatTourDay(i.departureDate),
              forceLtrValue: true,
            ),
            LabelValueRow(
              label: l10n.visitorsTicketsColonLabel,
              value: '${i.visitors}',
            ),
          ],
        ),
        gap,
        SectionCard(
          title: l10n.extraServicesTitle,
          children: <Widget>[
            if (i.addOns.isEmpty)
              Text(
                l10n.noAddOnsValue,
                style: TextStyle(fontSize: 13.sp, color: AppColors.textDark),
              )
            else
              Wrap(
                spacing: 6.w,
                runSpacing: 6.h,
                children: <Widget>[
                  for (final addOn in i.addOns)
                    TagChip(
                      label: l10n.addOnLong(
                        addOn.name,
                        formatTourPrice(addOn.price, i.currency),
                      ),
                      tone: TagChipTone.amber,
                    ),
                ],
              ),
          ],
        ),
        if (details.travellers.isNotEmpty) ...<Widget>[
          gap,
          SectionCard(
            title: l10n.travellersIdentitiesTitle,
            children: <Widget>[
              for (final (index, traveller) in details.travellers.indexed)
                _TravellerRow(index: index + 1, traveller: traveller),
            ],
          ),
        ],
        gap,
        SectionCard(
          title: l10n.totalEstimatedCostTitle,
          children: <Widget>[
            Text(
              formatTourPrice(i.totalAmount, i.currency),
              textDirection: TextDirection.ltr,
              textAlign: Directionality.of(context) == TextDirection.rtl
                  ? TextAlign.right
                  : TextAlign.left,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.submitted,
                height: 1.2,
              ),
            ),
          ],
        ),
        if (notes != null) ...<Widget>[
          gap,
          SectionCard(
            title: l10n.customerNotesTitle,
            children: <Widget>[
              Text(
                notes,
                textDirection: _directionOf(notes),
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textDark,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _TravellerRow extends StatelessWidget {
  const _TravellerRow({required this.index, required this.traveller});

  final int index;
  final TravellerEntity traveller;

  void _viewIdentity(BuildContext context) {
    final url = traveller.identityUrl;
    final uri = url == null ? null : Uri.tryParse(url);
    if (uri == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.identityUnavailableMessage)),
        );
      return;
    }
    // TODO(design): show the document in an in-app viewer.
    openExternal(context, uri);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final t = traveller;
    final meta = <String>[
      travellerTypeLabel(l10n, t.type),
      if (t.documentType.isNotEmpty) t.documentType,
    ];

    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.travellerLine(index, t.fullName),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                meta.length == 2
                    ? l10n.travellerMeta(meta[0], meta[1])
                    : meta.first,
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
        InkWell(
          onTap: () => _viewIdentity(context),
          borderRadius: BorderRadius.circular(4.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 2.w),
            child: Text(
              l10n.viewIdentityLink,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                height: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
