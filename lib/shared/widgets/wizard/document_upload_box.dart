import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/photos_section.dart';

/// Picks one image or PDF; null when cancelled.
typedef DocumentPicker = Future<String?> Function();

Future<String?> pickDocumentFromDevice() async {
  final files = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: const <String>['jpg', 'jpeg', 'png', 'pdf'],
  );
  return files.isEmpty ? null : files.first.path;
}

/// Tinted box to upload one document; shows the file once chosen.
class DocumentUploadBox extends StatelessWidget {
  const DocumentUploadBox({
    required this.hint,
    required this.path,
    required this.onChanged,
    super.key,
    this.pick = pickDocumentFromDevice,
    this.hasError = false,
  });

  final String hint;

  /// The chosen file or URL; null when empty.
  final String? path;

  /// Called with the new file, or null when removed.
  final ValueChanged<String?> onChanged;
  final DocumentPicker pick;
  final bool hasError;

  Future<void> _pick(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.pickDocumentError;
    try {
      final picked = await pick();
      if (picked != null) onChanged(picked);
    } on Exception {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = path;
    final radius = BorderRadius.circular(8.r);

    return Material(
      color: AppColors.uploadSurface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: hasError
            ? const BorderSide(color: AppColors.destructive)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: () => _pick(context),
        child: SizedBox(
          height: 90.h,
          child: current == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(
                      Icons.upload_outlined,
                      size: 22.w,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      hint,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                )
              : _ChosenFile(
                  file: ListingPhoto.fromPath(current),
                  onRemove: () => onChanged(null),
                ),
        ),
      ),
    );
  }
}

class _ChosenFile extends StatelessWidget {
  const _ChosenFile({required this.file, required this.onRemove});

  final ListingPhoto file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        if (file.isPdf)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                Icons.picture_as_pdf_outlined,
                size: 28.w,
                color: AppColors.destructive,
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  file.fileName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13.sp, color: AppColors.textDark),
                ),
              ),
            ],
          )
        else
          ListingImage(
            path: file.path,
            isLocalAsset: file.source == ListingPhotoSource.asset,
          ),
        PositionedDirectional(
          top: 6.w,
          end: 6.w,
          child: RemoveBadge(onTap: onRemove),
        ),
      ],
    );
  }
}
