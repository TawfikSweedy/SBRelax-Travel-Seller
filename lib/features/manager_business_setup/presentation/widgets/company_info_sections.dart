import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/widgets/company_request_texts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/label_value_row.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// Answers from the request's dynamic form, or a note that there are none.
class DynamicFormSection extends StatelessWidget {
  const DynamicFormSection({required this.fields, super.key});

  final List<FormFieldEntry> fields;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SectionCard(
      title: l10n.dynamicFormDataTitle,
      children: <Widget>[
        if (fields.isEmpty)
          Text(
            l10n.noDynamicData,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          )
        else
          for (final field in fields)
            LabelValueRow(label: field.label, value: field.value),
      ],
    );
  }
}

class CompanySetupSection extends StatelessWidget {
  const CompanySetupSection({required this.details, super.key});

  final CompanyRequestDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SectionCard(
      title: l10n.companySetupTitle,
      children: <Widget>[
        StackedField(
          label: l10n.proposedNamesCaps,
          value: details.proposedNames.join('\n'),
        ),
        StackedField(
          label: l10n.countryLegalEntityCaps,
          value: details.legalEntity.isEmpty
              ? details.country
              : '${details.country} (${details.legalEntity})',
        ),
        StackedField(
          label: l10n.selectedPackageCaps,
          value: details.packageName,
        ),
        StackedField(
          label: l10n.businessActivityCaps,
          value: details.businessActivity ?? l10n.notAvailableValue,
        ),
        StackedField(
          label: l10n.registeredAddressCaps,
          value: details.registeredAddress,
        ),
      ],
    );
  }
}

class CapitalDetailsSection extends StatelessWidget {
  const CapitalDetailsSection({required this.details, super.key});

  final CompanyRequestDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = details.currency;
    return SectionCard(
      title: l10n.capitalDetailsTitle,
      children: <Widget>[
        LabelValueRow(
          label: l10n.totalCapitalCaps,
          value: formatMoney(l10n, details.totalCapital, currency),
        ),
        LabelValueRow(
          label: l10n.shareValueCaps,
          value: formatMoney(l10n, details.shareValue, currency),
        ),
        LabelValueRow(
          label: l10n.sharesCountCaps,
          value: formatMoney(l10n, details.sharesCount, '').trim(),
        ),
      ],
    );
  }
}

class AgentPricingSection extends StatelessWidget {
  const AgentPricingSection({required this.details, super.key});

  final CompanyRequestDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = details.currency;
    return SectionCard(
      title: l10n.agentOfferPricingTitle,
      children: <Widget>[
        LabelValueRow(
          label: l10n.agentCodeCaps,
          value: details.agentCode ?? '—',
        ),
        LabelValueRow(
          label: l10n.basePriceCaps,
          value: formatMoney(l10n, details.basePrice, currency),
        ),
        LabelValueRow(
          label: l10n.discountCaps,
          value: '-${formatMoney(l10n, details.discount, currency)}',
          forceLtrValue: true,
        ),
        LabelValueRow(
          label: l10n.finalTotalCaps,
          value: formatMoney(l10n, details.finalTotal, currency),
          valueColor: AppColors.submitted,
        ),
      ],
    );
  }
}

class PartnersSection extends StatelessWidget {
  const PartnersSection({required this.partners, super.key});

  final List<CompanyPartnerEntity> partners;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SectionCard(
      title: l10n.partnersDirectorsTitle,
      children: <Widget>[
        for (final partner in partners)
          TintedBox(
            children: <Widget>[
              TitleWithCaption(title: partner.name, caption: partner.role),
              LabelValueRow(
                label: l10n.ownershipLabel,
                value: l10n.percentValue(
                  formatMoney(l10n, partner.ownershipPercent, '').trim(),
                ),
              ),
              LabelValueRow(
                label: l10n.nationalityLabel,
                value: partner.nationality,
              ),
              LabelValueRow(
                label: l10n.emailColonLabel,
                value: partner.email,
                forceLtrValue: true,
              ),
              LabelValueRow(
                label: l10n.phoneColonLabel,
                value: partner.phone,
                forceLtrValue: true,
              ),
            ],
          ),
      ],
    );
  }
}

class CompanyDocumentsSection extends StatelessWidget {
  const CompanyDocumentsSection({
    required this.documents,
    required this.onPreview,
    super.key,
  });

  final List<CompanyDocumentEntity> documents;
  final ValueChanged<CompanyDocumentEntity> onPreview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SectionCard(
      title: l10n.documentsVerificationTitle,
      children: <Widget>[
        for (final document in documents)
          TintedBox(
            spacing: 8,
            children: <Widget>[
              TitleWithCaption(
                title: document.name,
                caption: l10n.documentOwner(document.ownerName),
              ),
              OutlinedButton(
                onPressed: () => onPreview(document),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size.fromHeight(32.h),
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.secondary,
                  side: const BorderSide(color: AppColors.secondary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  textStyle: TextStyle(fontSize: 14.sp),
                ),
                child: Text(l10n.previewButton),
              ),
            ],
          ),
      ],
    );
  }
}
