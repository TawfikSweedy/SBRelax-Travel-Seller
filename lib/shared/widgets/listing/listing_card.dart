import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';

String formatListingPrice(num price) =>
    price % 1 == 0 ? price.toInt().toString() : price.toStringAsFixed(2);

class ListingMetric {
  const ListingMetric({
    required this.iconPath,
    required this.value,
    this.iconSize = 14,
  });

  final String iconPath;
  final String value;
  final double iconSize;
}

/// Hotel / vehicle card: cover photo with status badge, details, actions.
class ListingCard extends StatelessWidget {
  const ListingCard({
    required this.imagePath,
    required this.isLocalAsset,
    required this.statusLabel,
    required this.statusColor,
    required this.titleIconPath,
    required this.title,
    required this.location,
    required this.referenceCode,
    required this.metrics,
    required this.price,
    required this.onEdit,
    required this.onViewDetails,
    required this.onRestore,
    super.key,
    this.isArchived = false,
    this.isBusy = false,
    this.adminNote,
  });

  final String imagePath;
  final bool isLocalAsset;
  final String statusLabel;
  final Color statusColor;
  final String titleIconPath;
  final String title;
  final String location;
  final String referenceCode;
  final List<ListingMetric> metrics;
  final Widget price;
  final VoidCallback onEdit;
  final VoidCallback onViewDetails;
  final VoidCallback onRestore;

  /// Archived listings offer Restore instead of Edit / View Details.
  final bool isArchived;
  final bool isBusy;
  final String? adminNote;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final note = adminNote;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            height: 150.h,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ListingImage(path: imagePath, isLocalAsset: isLocalAsset),
                PositionedDirectional(
                  top: 10.h,
                  end: 8.w,
                  child: ListingStatusBadge(
                    label: statusLabel,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    SvgPicture.asset(titleIconPath, width: 16.w, height: 16.w),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: <Widget>[
                    SvgPicture.asset(
                      AssetPaths.hotelsPinIcon,
                      width: 14.w,
                      height: 14.w,
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _secondaryTextStyle,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 8.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    referenceCode,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Wrap(
                        spacing: 12.w,
                        runSpacing: 4.h,
                        children: <Widget>[
                          for (final metric in metrics) _Metric(metric: metric),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    price,
                  ],
                ),
                SizedBox(height: 8.h),
                if (isArchived)
                  _RestoreButton(
                    label: l10n.restoreButton,
                    isBusy: isBusy,
                    onPressed: onRestore,
                  )
                else
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _CardButton(
                          label: l10n.editButton,
                          iconPath: AssetPaths.hotelsEditIcon,
                          isFilled: false,
                          onPressed: onEdit,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: _CardButton(
                          label: l10n.viewDetailsButton,
                          iconPath: AssetPaths.hotelsRightIcon,
                          isFilled: true,
                          trailingIcon: true,
                          onPressed: onViewDetails,
                        ),
                      ),
                    ],
                  ),
                if (note != null && note.isNotEmpty) ...<Widget>[
                  SizedBox(height: 8.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsetsDirectional.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.noteBackground,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 12.sp,
                          height: 1.4,
                          color: AppColors.noteText,
                        ),
                        children: <InlineSpan>[
                          TextSpan(
                            text: l10n.administrationNotePrefix,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(text: ' $note'),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

TextStyle get _secondaryTextStyle => TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      height: 1.2,
      color: AppColors.textSecondary,
    );

class ListingStatusBadge extends StatelessWidget {
  const ListingStatusBadge({
    required this.label,
    required this.color,
    super.key,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6.w,
            height: 6.w,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              height: 1.2,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.metric});

  final ListingMetric metric;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SvgPicture.asset(
          metric.iconPath,
          width: metric.iconSize.w,
          height: metric.iconSize.w,
        ),
        SizedBox(width: 4.w),
        Text(metric.value, style: _secondaryTextStyle),
      ],
    );
  }
}

class _CardButton extends StatelessWidget {
  const _CardButton({
    required this.label,
    required this.iconPath,
    required this.isFilled,
    required this.onPressed,
    this.trailingIcon = false,
  });

  final String label;
  final String iconPath;
  final bool isFilled;
  final bool trailingIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final foreground = isFilled ? AppColors.white : AppColors.secondary;
    Widget icon = SvgPicture.asset(iconPath, width: 14.w, height: 14.w);
    if (trailingIcon) icon = DirectionalIcon(child: icon);
    final text = Flexible(
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          height: 1.2,
          color: foreground,
        ),
      ),
    );

    return SizedBox(
      height: 34.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: isFilled ? AppColors.secondary : AppColors.white,
          foregroundColor: foreground,
          side: const BorderSide(color: AppColors.secondary),
          minimumSize: Size.zero,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: trailingIcon
              ? <Widget>[text, SizedBox(width: 8.w), icon]
              : <Widget>[icon, SizedBox(width: 8.w), text],
        ),
      ),
    );
  }
}

class _RestoreButton extends StatelessWidget {
  const _RestoreButton({
    required this.label,
    required this.isBusy,
    required this.onPressed,
  });

  final String label;
  final bool isBusy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34.h,
      width: double.infinity,
      child: TextButton(
        onPressed: isBusy ? null : onPressed,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primaryLight,
          minimumSize: Size.zero,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: isBusy
            ? SizedBox(
                width: 16.w,
                height: 16.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SvgPicture.asset(
                    AssetPaths.hotelsRefreshIcon,
                    width: 14.w,
                    height: 14.w,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
