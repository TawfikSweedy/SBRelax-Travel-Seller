import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

/// E-Visas / company setups / total pending tiles.
class ApprovalsStats extends StatelessWidget {
  const ApprovalsStats({
    required this.pendingEVisas,
    required this.pendingCompanySetups,
    required this.totalPending,
    super.key,
  });

  final int pendingEVisas;
  final int pendingCompanySetups;
  final int totalPending;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.eVisasAwaitingReview,
            value: pendingEVisas,
            color: AppColors.attention,
          ),
          end: StatCountTile(
            label: l10n.companySetupsPending,
            value: pendingCompanySetups,
            color: AppColors.attention,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTile(
          label: l10n.totalPendingLabel,
          value: totalPending,
          color: AppColors.secondary,
        ),
      ],
    );
  }
}
