import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

/// Total / under review / approved / rejected / countries tiles.
class EVisasStats extends StatelessWidget {
  const EVisasStats({required this.overview, super.key});

  final EVisasOverviewEntity overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statTotalApplications,
            value: overview.totalApplications,
            color: AppColors.secondary,
          ),
          end: StatCountTile(
            label: l10n.approvalUnderReview,
            value: overview.underReview,
            color: AppColors.pending,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statApprovedVisas,
            value: overview.approved,
            color: AppColors.success,
          ),
          end: StatCountTile(
            label: l10n.statRejectedCancelled,
            value: overview.rejectedOrCancelled,
            color: AppColors.error,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTile(
          label: l10n.statSupportedCountries,
          value: overview.supportedCountries,
          color: AppColors.primary,
        ),
      ],
    );
  }
}
