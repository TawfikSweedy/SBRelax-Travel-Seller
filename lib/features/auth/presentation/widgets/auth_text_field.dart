import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    required this.controller,
    required this.label,
    required this.hint,
    super.key,
    this.prefixSvgPath,
    this.prefixIconData,
    this.isPassword = false,
    this.isRequired = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final String? prefixSvgPath;
  final IconData? prefixIconData;
  final bool isPassword;
  final bool isRequired;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  /// Above 1 the field is a fixed-height multi-line box.
  final int maxLines;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text.rich(
          TextSpan(
            text: widget.label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.secondary,
            ),
            children: widget.isRequired
                ? <InlineSpan>[
                    TextSpan(
                      text: ' *',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.error,
                      ),
                    ),
                  ]
                : null,
          ),
        ),
        SizedBox(height: 4.h),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && _obscure,
          minLines: widget.maxLines,
          maxLines: widget.maxLines,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          validator: widget.validator,
          onChanged: widget.onChanged,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
            ),
            isDense: true,
            constraints: BoxConstraints(minHeight: 40.h),
            contentPadding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            filled: true,
            fillColor: AppColors.white,
            prefixIconConstraints: BoxConstraints(
              minWidth: 36.w,
              minHeight: 20.h,
            ),
            prefixIcon: _buildPrefix(),
            suffixIconConstraints: BoxConstraints(
              minWidth: 36.w,
              minHeight: 20.h,
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _obscure = !_obscure;
                      });
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: SvgPicture.asset(
                      AssetPaths.authEyeIcon,
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(
                        _obscure ? AppColors.textSecondary : AppColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget? _buildPrefix() {
    if (widget.prefixSvgPath != null) {
      return Padding(
        padding: EdgeInsetsDirectional.only(start: 12.w, end: 8.w),
        child: SvgPicture.asset(
          widget.prefixSvgPath!,
          width: 14.w,
          height: 14.w,
          colorFilter: const ColorFilter.mode(
            AppColors.textSecondary,
            BlendMode.srcIn,
          ),
        ),
      );
    }
    if (widget.prefixIconData != null) {
      return Padding(
        padding: EdgeInsetsDirectional.only(start: 12.w, end: 8.w),
        child: Icon(
          widget.prefixIconData,
          size: 16.w,
          color: AppColors.textSecondary,
        ),
      );
    }
    return null;
  }
}
