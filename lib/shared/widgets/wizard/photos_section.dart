import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// Picks image files from the device; empty when cancelled.
typedef PhotoPicker = Future<List<String>> Function();

Future<List<String>> pickPhotosFromDevice() async {
  final files = await FilePicker.pickFiles(type: FileType.image);
  return files.map((f) => f.path).whereType<String>().toList();
}

/// Runs [pick] and hands the paths to [onPicked]; a failure shows a
/// SnackBar.
Future<void> pickAndAdd(
  BuildContext context, {
  required PhotoPicker pick,
  required ValueChanged<List<String>> onPicked,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = context.l10n.pickPhotosError;
  try {
    final paths = await pick();
    if (paths.isNotEmpty) onPicked(paths);
  } on Exception {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

/// Upload box and a grid of the chosen photos, at least [minPhotos].
class ListingPhotosSection extends StatelessWidget {
  const ListingPhotosSection({
    required this.title,
    required this.label,
    required this.photos,
    required this.minPhotos,
    required this.showError,
    required this.onAdd,
    required this.onRemove,
    super.key,
  });

  final String title;
  final String label;
  final List<ListingPhoto> photos;
  final int minPhotos;
  final bool showError;
  final VoidCallback onAdd;
  final ValueChanged<ListingPhoto> onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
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
        SizedBox(height: 16.h),
        FormFieldLabel(text: label, isRequired: true),
        SizedBox(height: 4.h),
        Material(
          color: AppColors.uploadSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
            side: showError
                ? const BorderSide(color: AppColors.destructive)
                : BorderSide.none,
          ),
          child: InkWell(
            onTap: onAdd,
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 12.w,
                vertical: 10.h,
              ),
              child: Column(
                children: <Widget>[
                  SvgPicture.asset(
                    AssetPaths.addHotelPhotosIcon,
                    width: 40.w,
                    height: 40.w,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    l10n.selectPhotosHint(minPhotos),
                    style:
                        TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (showError) FormErrorText(l10n.minPhotosError(minPhotos)),
        if (photos.isNotEmpty) ...<Widget>[
          SizedBox(height: 16.h),
          Text(
            l10n.photosSelectedCount(photos.length),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsetsDirectional.only(bottom: 4.h),
            itemCount: photos.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 21.w,
              mainAxisSpacing: 16.h,
            ),
            itemBuilder: (context, index) {
              final photo = photos[index];
              return _PhotoTile(photo: photo, onRemove: () => onRemove(photo));
            },
          ),
        ],
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.photo, required this.onRemove});

  final ListingPhoto photo;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x409C9C9C),
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            ListingImage(
              path: photo.path,
              isLocalAsset: photo.source == ListingPhotoSource.asset,
            ),
            PositionedDirectional(
              top: 4.w,
              end: 4.w,
              child: RemoveBadge(onTap: onRemove),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small red circle with a bin.
class RemoveBadge extends StatelessWidget {
  const RemoveBadge({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.destructive,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox.square(
          dimension: 23.w,
          child: Center(
            child: SvgPicture.asset(
              AssetPaths.addHotelPhotoDeleteIcon,
              width: 10.7.w,
              height: 12.w,
            ),
          ),
        ),
      ),
    );
  }
}
