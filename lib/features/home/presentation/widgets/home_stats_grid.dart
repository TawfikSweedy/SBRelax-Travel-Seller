import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';

class HomeStatsGrid extends StatelessWidget {
  const HomeStatsGrid({
    required this.stats,
    super.key,
  });

  final HomeStatsEntity stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final tiles = <_StatTileData>[
      _StatTileData(
        iconPath: AssetPaths.homeTileVehiclesIcon,
        label: l10n.statTotalVehicles,
        value: stats.totalVehicles.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileApprovedVehiclesIcon,
        label: l10n.statApprovedVehicles,
        value: stats.approvedVehicles.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileHotelsIcon,
        label: l10n.statTotalHotels,
        value: stats.totalHotels.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileApprovedStaysIcon,
        label: l10n.statApprovedStays,
        value: stats.approvedStays.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileUnderReviewIcon,
        label: l10n.statUnderReview,
        value: stats.underReview.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileViewsIcon,
        label: l10n.statCustomerViews,
        value: stats.customerViews.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileReviewsIcon,
        label: l10n.statGuestReviews,
        value: stats.guestReviews.toString(),
      ),
      _StatTileData(
        iconPath: AssetPaths.homeTileArchivedIcon,
        label: l10n.statArchived,
        value: stats.archived.toString(),
      ),
    ];

    return Column(
      children: <Widget>[
        for (var i = 0; i < tiles.length; i += 2) ...<Widget>[
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(child: _StatTile(data: tiles[i])),
                SizedBox(width: 12.w),
                Expanded(child: _StatTile(data: tiles[i + 1])),
              ],
            ),
          ),
          if (i + 2 < tiles.length) SizedBox(height: 12.h),
        ],
      ],
    );
  }
}

class _StatTileData {
  const _StatTileData({
    required this.iconPath,
    required this.label,
    required this.value,
  });

  /// 36px tile icon; the SVG carries its own tinted background.
  final String iconPath;
  final String label;
  final String value;
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.data});

  final _StatTileData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          SvgPicture.asset(data.iconPath, width: 36.w, height: 36.w),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  data.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  data.value,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
