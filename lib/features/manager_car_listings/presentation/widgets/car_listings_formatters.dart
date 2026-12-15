import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';

/// "9 Dec 2026"; "—" when there's no date.
String formatCarDate(BuildContext context, DateTime? date) => date == null
    ? '—'
    : DateFormat('d MMM y', Localizations.localeOf(context).toLanguageTag())
        .format(date);

/// "90 USD".
String formatCarAmount(num amount, String currency) =>
    '${NumberFormat.decimalPattern('en').format(amount)} $currency';

/// "10%".
String formatPercent(num value) =>
    '${NumberFormat.decimalPattern('en').format(value)}%';

String carStatusLabel(AppLocalizations l10n, CarListingStatus status) =>
    switch (status) {
      CarListingStatus.submitted => l10n.statusSubmitted,
      CarListingStatus.underReview => l10n.approvalUnderReview,
      CarListingStatus.approved => l10n.approvalApproved,
      CarListingStatus.rejected => l10n.approvalRejected,
      CarListingStatus.archived => l10n.statusArchived,
    };

class CarStatusBadge extends StatelessWidget {
  const CarStatusBadge({required this.status, super.key});

  final CarListingStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, background) = switch (status) {
      CarListingStatus.submitted => (
          AppColors.submitted,
          AppColors.documentTile,
        ),
      CarListingStatus.underReview => (
          AppColors.pending,
          AppColors.pendingLight,
        ),
      CarListingStatus.approved => (AppColors.success, AppColors.successLight),
      CarListingStatus.rejected => (AppColors.error, AppColors.errorLight),
      CarListingStatus.archived => (
          AppColors.textSecondary,
          AppColors.neutralBadge,
        ),
    };
    return DotBadge(
      label: carStatusLabel(context.l10n, status),
      color: color,
      background: background,
    );
  }
}
