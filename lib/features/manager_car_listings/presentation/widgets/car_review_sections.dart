import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/document_file_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/tag_chip.dart';

String _orDash(String value) => value.trim().isEmpty ? '—' : value;

/// Reference on the start, status badge on the end.
class CarReviewHeader extends StatelessWidget {
  const CarReviewHeader({required this.details, super.key});

  final CarListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            details.reference,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        CarStatusBadge(status: details.status),
      ],
    );
  }
}

class CarVehicleSection extends StatelessWidget {
  const CarVehicleSection({required this.details, super.key});

  final CarListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = details;

    return SectionCard(
      title: l10n.vehicleSectionTitle,
      children: <Widget>[
        LabelValueRow(
          label: l10n.vinLabel,
          value: _orDash(d.vin),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.plateLabel,
          value: _orDash(d.plate),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.transmissionDriveLabel,
          value: _orDash(
            <String>[d.transmission, d.drive]
                .where((part) => part.isNotEmpty)
                .join(' · '),
          ),
        ),
        LabelValueRow(
          label: l10n.seatsDoorsLabel,
          value: '${d.seats} / ${d.doors}',
          forceLtrValue: true,
        ),
        LabelValueRow(label: l10n.fuelLabel, value: _orDash(d.fuel)),
      ],
    );
  }
}

class CarAgentSection extends StatelessWidget {
  const CarAgentSection({required this.agent, super.key});

  final CarAgentContactEntity agent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SectionCard(
      title: l10n.agentAndContactTitle,
      children: <Widget>[
        LabelValueRow(label: l10n.companyLabel, value: _orDash(agent.company)),
        LabelValueRow(label: l10n.nameLabel, value: _orDash(agent.name)),
        LabelValueRow(
          label: l10n.emailLabel,
          value: _orDash(agent.email),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.phoneLabel,
          value: _orDash(agent.phone),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.locationLabel,
          value: _orDash(agent.location),
        ),
      ],
    );
  }
}

class CarPricingSection extends StatelessWidget {
  const CarPricingSection({required this.details, super.key});

  final CarListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = details;

    return SectionCard(
      title: l10n.pricingAndTermsTitle,
      children: <Widget>[
        LabelValueRow(
          label: l10n.dailyLabel,
          value: formatCarAmount(d.dailyPrice, d.currency),
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.weeklyDiscountShortLabel,
          value: formatPercent(d.weeklyDiscountPercent),
        ),
        LabelValueRow(
          label: l10n.monthlyDiscountShortLabel,
          value: formatPercent(d.monthlyDiscountPercent),
        ),
        LabelValueRow(
          label: l10n.depositLabel,
          value: formatCarAmount(d.deposit, d.currency),
          forceLtrValue: true,
        ),
        LabelValueRow(label: l10n.mileageLabel, value: _orDash(d.mileage)),
      ],
    );
  }
}

class CarRegistrationSection extends StatelessWidget {
  const CarRegistrationSection({required this.details, super.key});

  final CarListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = details;

    return SectionCard(
      title: l10n.registrationAndInsuranceTitle,
      children: <Widget>[
        LabelValueRow(
          label: l10n.registrationExpiryShortLabel,
          value: formatCarDate(context, d.registrationExpiry),
        ),
        LabelValueRow(
          label: l10n.insuranceTypeShortLabel,
          value: _orDash(d.insuranceType),
        ),
        LabelValueRow(
          label: l10n.insuranceCompanyShortLabel,
          value: _orDash(d.insuranceCompany),
        ),
        LabelValueRow(
          label: l10n.insuranceExpiryShortLabel,
          value: formatCarDate(context, d.insuranceExpiry),
        ),
      ],
    );
  }
}

/// Registration and insurance files only admins can see.
class CarDocumentsSection extends StatelessWidget {
  const CarDocumentsSection({
    required this.documents,
    required this.onPreview,
    super.key,
  });

  final List<CarDocumentEntity> documents;
  final ValueChanged<CarDocumentEntity> onPreview;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: context.l10n.privateDocumentsTitle,
      children: <Widget>[
        for (final document in documents)
          DocumentFileRow(
            name: document.name,
            sizeKb: document.sizeKb,
            nameColor: AppColors.textPrimary,
            onPreview: () => onPreview(document),
          ),
      ],
    );
  }
}

/// Description text and the car's feature tags.
class CarDescriptionSection extends StatelessWidget {
  const CarDescriptionSection({required this.details, super.key});

  final CarListingDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: context.l10n.descriptionTitle,
      children: <Widget>[
        if (details.description.isNotEmpty)
          Text(
            details.description,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textDark,
              height: 1.4,
            ),
          ),
        if (details.features.isNotEmpty)
          Wrap(
            spacing: 6.w,
            runSpacing: 6.h,
            children: <Widget>[
              for (final feature in details.features)
                TagChip(label: feature, tone: TagChipTone.info),
            ],
          ),
      ],
    );
  }
}
