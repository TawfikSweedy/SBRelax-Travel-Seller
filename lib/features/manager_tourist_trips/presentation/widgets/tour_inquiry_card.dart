import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/inquiry_status_menu.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/trip_action_button.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/trip_label_rows.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/tag_chip.dart';

/// Yellow map tile leading a tour inquiry.
class TourInquiryIcon extends StatelessWidget {
  const TourInquiryIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.w,
      height: 40.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.moduleYellow,
        borderRadius: BorderRadius.circular(8.89.r),
      ),
      child: const SvgIcon(
        AssetPaths.managerMapIcon,
        size: 20,
        color: AppColors.featured,
      ),
    );
  }
}

/// One web or app tour inquiry with its status menu and actions.
class TourInquiryCard extends StatelessWidget {
  const TourInquiryCard({
    required this.inquiry,
    required this.isBusy,
    required this.onStatusChanged,
    required this.onViewDetails,
    required this.onDelete,
    super.key,
  });

  final TourInquiryEntity inquiry;

  /// Disables the status menu and "Delete" while a change is saved.
  final bool isBusy;
  final ValueChanged<TourInquiryStatus> onStatusChanged;
  final VoidCallback onViewDetails;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final i = inquiry;
    final place = <String>[i.country, i.city].where((s) => s.isNotEmpty);

    return ReviewCard(
      children: <Widget>[
        ReviewCardHeader(
          leading: const TourInquiryIcon(),
          title: '#${i.reference}',
          caption: l10n.inquirySourceLine(
            i.source,
            formatInquiryDateTime(context, i.submittedAt),
          ),
          badge: InquiryStatusMenu(
            status: i.status,
            onSelected: isBusy ? null : onStatusChanged,
          ),
        ),
        LabelLinesRow(
          label: l10n.customerContactLabel,
          lines: <ValueLine>[
            (text: i.customerName, ltr: false),
            if (i.customerPhone.isNotEmpty) (text: i.customerPhone, ltr: true),
            if (i.customerEmail.isNotEmpty) (text: i.customerEmail, ltr: true),
          ],
        ),
        LabelLinesRow(
          label: l10n.attractionLabel,
          lines: <ValueLine>[
            (text: i.attractionName, ltr: false),
            if (place.isNotEmpty) (text: place.join(' - '), ltr: false),
          ],
        ),
        LabelValueRow(
          label: l10n.dateVisitorsLabel,
          value: l10n.dateTicketsLine(
            formatTourDay(i.departureDate),
            l10n.ticketsCount(i.visitors),
          ),
        ),
        if (i.addOns.isEmpty)
          LabelValueRow(
            label: l10n.selectedAddOnsLabel,
            value: l10n.noAddOnsValue,
          )
        else
          LabelTrailingRow(
            label: l10n.selectedAddOnsLabel,
            trailing: Wrap(
              alignment: WrapAlignment.end,
              spacing: 6.w,
              runSpacing: 6.h,
              children: <Widget>[
                for (final addOn in i.addOns)
                  TagChip(
                    label: l10n.addOnShort(
                      addOn.name,
                      formatTourSymbolPrice(addOn.price, i.currency),
                    ),
                    tone: TagChipTone.amber,
                  ),
              ],
            ),
          ),
        LabelValueRow(
          label: l10n.totalAmountLabel,
          value: formatTourPrice(i.totalAmount, i.currency),
          forceLtrValue: true,
        ),
        TripActionRow(
          buttons: <TripActionButton>[
            TripActionButton(
              label: l10n.viewDetailsButton,
              kind: TripActionKind.primary,
              onPressed: onViewDetails,
            ),
            TripActionButton(
              label: l10n.whatsappButton,
              kind: TripActionKind.soft,
              onPressed: i.customerPhone.isEmpty
                  ? null
                  : () => openExternal(context, whatsAppUri(i.customerPhone)),
            ),
            TripActionButton(
              label: l10n.deleteButton,
              kind: TripActionKind.danger,
              onPressed: isBusy ? null : onDelete,
            ),
          ],
        ),
      ],
    );
  }
}
