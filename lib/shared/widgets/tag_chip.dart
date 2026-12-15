import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Colors of a [TagChip].
enum TagChipTone {
  /// Gray, regular weight.
  neutral,

  /// Light blue, e.g. a facility or a car feature.
  info,

  /// Amber, e.g. a paid add-on.
  amber,

  /// Green, e.g. an amenity.
  mint,
}

/// Small rounded tag.
class TagChip extends StatelessWidget {
  const TagChip({
    required this.label,
    this.tone = TagChipTone.neutral,
    super.key,
  });

  final String label;
  final TagChipTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, border, text) = switch (tone) {
      TagChipTone.neutral => (
          AppColors.surfaceMuted,
          AppColors.chipBorder,
          AppColors.textDark,
        ),
      TagChipTone.info => (
          AppColors.facilityHighlight,
          AppColors.facilityHighlightBorder,
          AppColors.facilityHighlightText,
        ),
      TagChipTone.amber => (
          AppColors.amberLight,
          AppColors.amberBorder,
          AppColors.amberText,
        ),
      TagChipTone.mint => (
          AppColors.mintLight,
          AppColors.mintBorder,
          AppColors.mintText,
        ),
    };

    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: border),
      ),
      // Labels from the API keep their own direction in either layout.
      child: Text(
        label,
        textDirection: Bidi.detectRtlDirectionality(label)
            ? TextDirection.rtl
            : TextDirection.ltr,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight:
              tone == TagChipTone.neutral ? FontWeight.w400 : FontWeight.w600,
          color: text,
          height: 1.2,
        ),
      ),
    );
  }
}
