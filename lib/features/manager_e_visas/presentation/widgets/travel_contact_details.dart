import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// Destination, dates, purpose and the applicant's contact info.
class TravelContactDetails extends StatelessWidget {
  const TravelContactDetails({required this.details, super.key});

  final EVisaApplicationDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final date =
        DateFormat.yMd(Localizations.localeOf(context).toLanguageTag());
    final rows = <(String, String)>[
      (l10n.destinationLabel, details.destination),
      (l10n.travelDateLabel, date.format(details.travelDate)),
      (l10n.stayDurationLabel, l10n.daysCount(details.stayDays)),
      (l10n.visitPurposeLabel, details.visitPurpose),
    ];

    return SectionCard(
      title: l10n.travelContactDetailsTitle,
      children: <Widget>[
        for (final (label, value) in rows) _Row(label: label, value: value),
        const Divider(height: 1, color: AppColors.border),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.directContactLabel,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
                height: 1.2,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              details.email,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
                height: 1.3,
              ),
            ),
            SizedBox(height: 2.h),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                details.phone,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}
