import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

extension CarStatusStyle on CarStatus {
  String label(AppLocalizations l10n) => switch (this) {
        CarStatus.approved => l10n.statusApproved,
        CarStatus.underReview => l10n.statusUnderReview,
        CarStatus.submitted => l10n.statusSubmitted,
        CarStatus.rejected => l10n.statusRejected,
        CarStatus.archived => l10n.statusArchived,
      };

  Color get color => switch (this) {
        CarStatus.approved => AppColors.success,
        CarStatus.underReview => AppColors.pending,
        CarStatus.submitted => AppColors.submitted,
        CarStatus.rejected => AppColors.error,
        CarStatus.archived => AppColors.textSecondary,
      };
}

extension CarTransmissionLabel on CarTransmission {
  String label(AppLocalizations l10n) => switch (this) {
        CarTransmission.automatic => l10n.transmissionAutomatic,
        CarTransmission.manual => l10n.transmissionManual,
      };
}

extension CarFuelTypeLabel on CarFuelType {
  String label(AppLocalizations l10n) => switch (this) {
        CarFuelType.petrol => l10n.fuelPetrol,
        CarFuelType.diesel => l10n.fuelDiesel,
        CarFuelType.hybrid => l10n.fuelHybrid,
        CarFuelType.electric => l10n.fuelElectric,
      };
}

extension CarDriveSystemLabel on CarDriveSystem {
  String label(AppLocalizations l10n) => switch (this) {
        CarDriveSystem.awd => l10n.driveAwd,
        CarDriveSystem.fwd => l10n.driveFwd,
        CarDriveSystem.rwd => l10n.driveRwd,
      };
}
