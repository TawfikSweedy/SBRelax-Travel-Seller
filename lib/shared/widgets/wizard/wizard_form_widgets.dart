import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// "Hotel Name *" style label.
class FormFieldLabel extends StatelessWidget {
  const FormFieldLabel({
    required this.text,
    super.key,
    this.isRequired = false,
    this.fontSize = 14,
  });

  final String text;
  final bool isRequired;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: fontSize.sp,
          fontWeight: FontWeight.w600,
          height: 1.3,
          color: AppColors.secondary,
        ),
        children: <InlineSpan>[
          TextSpan(text: text),
          if (isRequired)
            const TextSpan(
              text: ' *',
              style: TextStyle(color: AppColors.destructive),
            ),
        ],
      ),
    );
  }
}

class FormErrorText extends StatelessWidget {
  const FormErrorText(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 4.h),
      child: Text(
        message,
        style: TextStyle(
          fontSize: 12.sp,
          height: 1.3,
          color: AppColors.destructive,
        ),
      ),
    );
  }
}

/// Label, field and an optional error under it.
class LabeledField extends StatelessWidget {
  const LabeledField({
    required this.label,
    required this.child,
    super.key,
    this.isRequired = false,
    this.error,
  });

  final String label;
  final bool isRequired;
  final Widget child;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final message = error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FormFieldLabel(text: label, isRequired: isRequired),
        SizedBox(height: 4.h),
        child,
        if (message != null) FormErrorText(message),
      ],
    );
  }
}

InputBorder _border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: color),
    );

InputDecoration formInputDecoration({
  required String hint,
  bool hasError = false,
  Widget? prefix,
}) {
  final enabled = _border(hasError ? AppColors.destructive : AppColors.border);
  return InputDecoration(
    isDense: true,
    hintText: hint,
    hintStyle: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
    ),
    filled: true,
    fillColor: AppColors.white,
    contentPadding: EdgeInsetsDirectional.symmetric(
      horizontal: 12.w,
      vertical: 11.h,
    ),
    prefixIcon: prefix,
    prefixIconConstraints: const BoxConstraints(),
    border: enabled,
    enabledBorder: enabled,
    focusedBorder: _border(
      hasError ? AppColors.destructive : AppColors.primary,
    ),
  );
}

TextStyle get formInputTextStyle =>
    TextStyle(fontSize: 14.sp, color: AppColors.textPrimary);

class FormTextInput extends StatelessWidget {
  const FormTextInput({
    required this.controller,
    required this.hint,
    required this.onChanged,
    super.key,
    this.hasError = false,
    this.minLines = 1,
    this.textInputAction = TextInputAction.next,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool hasError;
  final int minLines;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    final multiline = minLines > 1;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      minLines: minLines,
      maxLines: multiline ? null : 1,
      keyboardType: multiline ? TextInputType.multiline : TextInputType.text,
      textInputAction: multiline ? TextInputAction.newline : textInputAction,
      textCapitalization: TextCapitalization.sentences,
      style: formInputTextStyle,
      decoration: formInputDecoration(hint: hint, hasError: hasError),
    );
  }
}

/// "$ | 00.00" amount field.
class PriceInput extends StatelessWidget {
  const PriceInput({
    required this.controller,
    required this.hint,
    required this.onChanged,
    super.key,
    this.hasError = false,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
      ],
      style: formInputTextStyle,
      decoration: formInputDecoration(
        hint: hint,
        hasError: hasError,
        prefix: Padding(
          padding: EdgeInsetsDirectional.only(start: 12.w, end: 10.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                r'$',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(width: 10.w),
              Container(width: 1, height: 19.h, color: AppColors.border),
            ],
          ),
        ),
      ),
    );
  }
}

/// Minus / value / plus. [large] is the full-width capacity variant.
class CounterField extends StatelessWidget {
  const CounterField({
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
    super.key,
    this.large = false,
  });

  final String value;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      value,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
    );

    if (large) {
      return Row(
        children: <Widget>[
          _StepButton(
            iconPath: AssetPaths.addHotelMinusLargeIcon,
            size: 36,
            onTap: onDecrement,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Container(
              height: 40.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.border),
              ),
              child: text,
            ),
          ),
          SizedBox(width: 8.w),
          _StepButton(
            iconPath: AssetPaths.addHotelPlusLargeIcon,
            size: 36,
            onTap: onIncrement,
          ),
        ],
      );
    }

    return Container(
      height: 40.h,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          _StepButton(
            iconPath: AssetPaths.addHotelMinusIcon,
            size: 30,
            onTap: onDecrement,
          ),
          Expanded(child: Center(child: text)),
          _StepButton(
            iconPath: AssetPaths.addHotelPlusIcon,
            size: 30,
            onTap: onIncrement,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.iconPath,
    required this.size,
    required this.onTap,
  });

  final String iconPath;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6.r),
        child: SvgPicture.asset(iconPath, width: size.w, height: size.w),
      ),
    );
  }
}

/// Rounded-square checkbox with a label.
class FormCheckbox extends StatelessWidget {
  const FormCheckbox({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
    this.size = 22,
    this.fontSize = 14,
    this.labelColor = AppColors.textSecondary,
  });

  final String label;
  final bool value;
  final VoidCallback onChanged;
  final double size;
  final double fontSize;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChanged,
      borderRadius: BorderRadius.circular(6.r),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox.square(
            dimension: size.w,
            child: value
                ? DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(size.w * 0.3),
                    ),
                    child: SvgPicture.asset(
                      AssetPaths.addHotelStepCheckIcon,
                      width: size.w,
                      height: size.w,
                    ),
                  )
                : SvgPicture.asset(
                    AssetPaths.addHotelCheckboxIcon,
                    width: size.w,
                    height: size.w,
                  ),
          ),
          SizedBox(width: 8.w),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: fontSize.sp,
                height: 1.3,
                color: value ? AppColors.textPrimary : labelColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FormRadio extends StatelessWidget {
  const FormRadio({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (selected)
            Container(
              width: 18.w,
              height: 18.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 1.5),
              ),
              child: Container(
                width: 10.w,
                height: 10.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
              ),
            )
          else
            SvgPicture.asset(
              AssetPaths.addHotelRadioIcon,
              width: 18.w,
              height: 18.w,
            ),
          SizedBox(width: 8.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              color: selected ? AppColors.textPrimary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom Back / Next pair. A null [backLabel] leaves only the main button.
class WizardButtons extends StatelessWidget {
  const WizardButtons({
    required this.backLabel,
    required this.nextLabel,
    required this.onBack,
    required this.onNext,
    super.key,
    this.isLoading = false,
  });

  final String? backLabel;
  final String nextLabel;
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final textStyle = TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w400);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 16.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (backLabel case final label?) ...<Widget>[
              SizedBox(
                width: 150.w,
                height: 40.h,
                child: OutlinedButton(
                  onPressed: onBack,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.secondary,
                    side: const BorderSide(color: AppColors.secondary),
                    padding: EdgeInsets.zero,
                    shape: shape,
                  ),
                  child: Text(label, style: textStyle),
                ),
              ),
              SizedBox(width: 12.w),
            ],
            SizedBox(
              width: 150.w,
              height: 40.h,
              child: ElevatedButton(
                onPressed: isLoading ? null : onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.white,
                  disabledBackgroundColor: AppColors.secondary,
                  elevation: 0,
                  padding: EdgeInsets.zero,
                  shape: shape,
                ),
                child: isLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : Text(
                        nextLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
