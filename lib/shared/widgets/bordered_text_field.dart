import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Plain text input with the design's thin gray border.
///
/// [height] above one line makes it a top-aligned multiline box.
class BorderedTextField extends StatelessWidget {
  const BorderedTextField({
    required this.controller,
    this.onChanged,
    this.height = 40,
    this.label,
    this.hint,
    this.textInputAction,
    this.readOnly = false,
    super.key,
  });

  static const double _lineHeight = 1.2;

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final double height;

  /// Read by screen readers; the visible label sits above the field.
  final String? label;

  /// Gray placeholder inside the field.
  final String? hint;
  final TextInputAction? textInputAction;

  /// Shows the text without letting it be edited.
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final multiline = height > 40;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: const BorderSide(color: AppColors.border),
    );

    final field = Semantics(
      label: label,
      textField: true,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        readOnly: readOnly,
        expands: multiline,
        maxLines: multiline ? null : 1,
        keyboardType: multiline ? TextInputType.multiline : TextInputType.text,
        textInputAction: textInputAction,
        textAlignVertical:
            multiline ? TextAlignVertical.top : TextAlignVertical.center,
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColors.textDark,
          height: _lineHeight,
        ),
        decoration: InputDecoration(
          isDense: true,
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: 14.sp,
            color: AppColors.textSecondary,
            height: _lineHeight,
          ),
          filled: true,
          fillColor: AppColors.white,
          // A one-line field doesn't stretch to its parent, so its padding
          // makes up the rest of [height].
          contentPadding: multiline
              ? EdgeInsetsDirectional.fromSTEB(12.w, 10.h, 12.w, 11.h)
              : EdgeInsetsDirectional.symmetric(
                  horizontal: 12.w,
                  vertical: (height.h - 14.sp * _lineHeight) / 2,
                ),
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: const BorderSide(color: AppColors.secondary),
          ),
        ),
      ),
    );

    return multiline ? SizedBox(height: height.h, child: field) : field;
  }
}
