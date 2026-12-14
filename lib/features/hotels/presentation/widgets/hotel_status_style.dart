import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

extension HotelStatusStyle on HotelStatus {
  String label(AppLocalizations l10n) => switch (this) {
        HotelStatus.approved => l10n.statusApproved,
        HotelStatus.underReview => l10n.statusUnderReview,
        HotelStatus.submitted => l10n.statusSubmitted,
        HotelStatus.rejected => l10n.statusRejected,
        HotelStatus.archived => l10n.statusArchived,
      };

  Color get color => switch (this) {
        HotelStatus.approved => AppColors.success,
        HotelStatus.underReview => AppColors.pending,
        HotelStatus.submitted => AppColors.submitted,
        HotelStatus.rejected => AppColors.error,
        HotelStatus.archived => AppColors.textSecondary,
      };
}
