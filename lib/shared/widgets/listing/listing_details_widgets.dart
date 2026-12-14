import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Building blocks shared by the hotel and vehicle details pages.

TextStyle get listingBodyTextStyle => TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
    );

/// App bar with the design's back arrow, "Details" title and a delete action.
class ListingDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ListingDetailsAppBar({
    required this.deleteLabel,
    required this.isDeleting,
    required this.onDelete,
    super.key,
    this.showDelete = true,
  });

  final String deleteLabel;
  final bool isDeleting;
  final VoidCallback onDelete;
  final bool showDelete;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 46.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.w),
        child: Center(
          child: InkWell(
            onTap: () => Navigator.of(context).maybePop(),
            customBorder: const CircleBorder(),
            child: DirectionalIcon(
              child: SvgPicture.asset(
                AssetPaths.hotelsBackIcon,
                width: 30.w,
                height: 30.w,
              ),
            ),
          ),
        ),
      ),
      title: Text(
        context.l10n.detailsTitle,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      actions: <Widget>[
        if (showDelete)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 16.w),
            child: _DeleteButton(
              label: deleteLabel,
              isBusy: isDeleting,
              onPressed: onDelete,
            ),
          ),
      ],
    );
  }
}

class _DeleteButton extends StatelessWidget {
  const _DeleteButton({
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
      height: 24.h,
      child: TextButton(
        onPressed: isBusy ? null : onPressed,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.destructive,
          disabledBackgroundColor: AppColors.destructive.withValues(alpha: 0.6),
          foregroundColor: AppColors.white,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: isBusy
            ? SizedBox(
                width: 12.w,
                height: 12.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 1.5,
                  color: AppColors.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SvgPicture.asset(
                    AssetPaths.hotelsTrashIcon,
                    width: 10.67.w,
                    height: 12.w,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Cover photo plus up to four thumbnails; the last one shows "N+ More".
class ListingGallery extends StatelessWidget {
  const ListingGallery({
    required this.images,
    required this.isLocalAsset,
    super.key,
  });

  final List<String> images;
  final bool isLocalAsset;

  static const int _thumbSlots = 4;

  @override
  Widget build(BuildContext context) {
    final thumbs = images.skip(1).take(_thumbSlots).toList();
    // Images the user cannot see uncovered: the last thumb and beyond.
    final hiddenCount = images.length - _thumbSlots;
    final showMoreOverlay = images.length > 1 + _thumbSlots;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
          child: SizedBox(
            height: 190.h,
            child: ListingImage(
              path: images.isEmpty ? '' : images.first,
              isLocalAsset: isLocalAsset,
            ),
          ),
        ),
        if (thumbs.isNotEmpty) ...<Widget>[
          SizedBox(height: 4.h),
          SizedBox(
            height: 88.h,
            child: Row(
              children: <Widget>[
                for (var i = 0; i < _thumbSlots; i++) ...<Widget>[
                  if (i > 0) SizedBox(width: 4.w),
                  Expanded(
                    child: i < thumbs.length
                        ? Stack(
                            fit: StackFit.expand,
                            children: <Widget>[
                              ListingImage(
                                path: thumbs[i],
                                isLocalAsset: isLocalAsset,
                              ),
                              if (showMoreOverlay && i == _thumbSlots - 1)
                                _MoreOverlay(count: hiddenCount),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _MoreOverlay extends StatelessWidget {
  const _MoreOverlay({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 18.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    );

    return ColoredBox(
      color: AppColors.black.withValues(alpha: 0.5),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('$count+', style: style),
            Text(context.l10n.galleryMoreLabel, style: style),
          ],
        ),
      ),
    );
  }
}

class ListingRatingChip extends StatelessWidget {
  const ListingRatingChip({required this.rating, super.key});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final style = TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
    );

    // TODO(reviews): make "View" open the reviews screen once it exists.
    return Container(
      height: 24.h,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.chipSurface,
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(8.r),
          bottomEnd: Radius.circular(8.r),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgPicture.asset(
            AssetPaths.hotelsRatingStarIcon,
            width: 12.w,
            height: 12.w,
          ),
          SizedBox(width: 8.w),
          Text(rating.toStringAsFixed(1), style: style),
          SizedBox(width: 4.w),
          Text(
            context.l10n.viewReviewsLink,
            style: style.copyWith(decoration: TextDecoration.underline),
          ),
          SizedBox(width: 4.w),
          // The asset points down; turn it to point forward.
          RotatedBox(
            quarterTurns: isRtl ? 1 : 3,
            child: SvgPicture.asset(
              AssetPaths.hotelsChevronIcon,
              width: 11.w,
              height: 6.w,
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsSectionCard extends StatelessWidget {
  const DetailsSectionCard({
    required this.title,
    required this.child,
    super.key,
    this.spacing = 8,
  });

  final String title;
  final Widget child;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: spacing.h),
          child,
        ],
      ),
    );
  }
}

/// Icon + label pair used in the facilities / features card.
class FeatureItem extends StatelessWidget {
  const FeatureItem({required this.label, super.key, this.iconPath});

  final String label;
  final String? iconPath;

  @override
  Widget build(BuildContext context) {
    final icon = iconPath;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: 15.w,
          child: icon != null
              ? SvgPicture.asset(icon, height: 15.w)
              : const SvgIcon(
                  AssetPaths.reqCheckc18,
                  size: 15,
                  color: AppColors.textSecondary,
                ),
        ),
        SizedBox(width: 8.w),
        Text(label, style: listingBodyTextStyle),
      ],
    );
  }
}

/// Static map preview.
// TODO(maps): replace the static preview with a real map.
class MapPreview extends StatelessWidget {
  const MapPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        AssetPaths.hotelMapPlaceholder,
        height: 100.h,
        fit: BoxFit.cover,
      ),
    );
  }
}

class AddressRow extends StatelessWidget {
  const AddressRow({required this.address, super.key});

  final String address;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SvgPicture.asset(
          AssetPaths.hotelsLocationPinIcon,
          width: 11.67.w,
          height: 15.w,
        ),
        SizedBox(width: 8.w),
        Expanded(child: Text(address, style: listingBodyTextStyle)),
      ],
    );
  }
}

class ExpandableText extends StatefulWidget {
  const ExpandableText({required this.text, super.key});

  final String text;

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  static const int _collapsedLength = 220;

  late final TapGestureRecognizer _toggle = TapGestureRecognizer()
    ..onTap = () => setState(() => _expanded = !_expanded);
  bool _expanded = false;

  @override
  void dispose() {
    _toggle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isLong = widget.text.length > _collapsedLength;
    if (!isLong) return Text(widget.text, style: listingBodyTextStyle);

    final visible = _expanded
        ? '${widget.text} '
        : '${widget.text.substring(0, _collapsedLength).trimRight()}… ';

    return Text.rich(
      TextSpan(
        style: listingBodyTextStyle,
        children: <InlineSpan>[
          TextSpan(text: visible),
          TextSpan(
            text: _expanded ? l10n.seeLess : l10n.seeMore,
            style: const TextStyle(fontWeight: FontWeight.w600),
            recognizer: _toggle,
          ),
        ],
      ),
    );
  }
}

/// Rounded bottom bar holding the "Edit Listing" button.
class DetailsBottomBar extends StatelessWidget {
  const DetailsBottomBar({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.1),
            blurRadius: 6,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 20.h, 16.w, 12.h),
          child: Center(
            heightFactor: 1,
            child: NavyActionButton(
              label: label,
              width: 300.w,
              onPressed: onPressed,
            ),
          ),
        ),
      ),
    );
  }
}
