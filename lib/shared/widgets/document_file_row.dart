import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// An uploaded file: blue doc tile, name over its size, and a preview eye.
class DocumentFileRow extends StatelessWidget {
  const DocumentFileRow({
    required this.name,
    required this.sizeKb,
    required this.onPreview,
    this.nameColor = AppColors.textDark,
    super.key,
  });

  final String name;
  final int sizeKb;
  final VoidCallback onPreview;
  final Color nameColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 36.w,
          height: 36.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.documentTile,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: const SvgIcon(AssetPaths.reqDoc18, size: 18),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                name,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: nameColor,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                context.l10n.fileSizeKb(sizeKb),
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onPreview,
          padding: EdgeInsets.zero,
          constraints: BoxConstraints.tight(Size.square(36.w)),
          icon: const SvgIcon(AssetPaths.reqEye18, size: 18),
          tooltip: name,
        ),
      ],
    );
  }
}
