import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';

/// Swipeable photos with a "1 / 7" counter in the corner.
class PhotoGallery extends StatefulWidget {
  const PhotoGallery({required this.images, super.key});

  final List<String> images;

  @override
  State<PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<PhotoGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.images;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        height: 200.h,
        child: Stack(
          children: <Widget>[
            if (images.isEmpty)
              const ListingImage(path: '', isLocalAsset: false)
            else
              PageView.builder(
                itemCount: images.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) =>
                    ListingImage(path: images[i], isLocalAsset: false),
              ),
            if (images.length > 1)
              PositionedDirectional(
                end: 10.w,
                bottom: 10.h,
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 8.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    context.l10n.photoCounter(_index + 1, images.length),
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
