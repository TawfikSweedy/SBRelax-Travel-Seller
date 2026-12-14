import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

class OtpCodeInput extends StatefulWidget {
  const OtpCodeInput({
    required this.onChanged,
    super.key,
    this.length = 4,
    this.hasError = false,
    this.boxSize = 64,
  });

  final int length;

  /// Width and height of each digit box.
  final double boxSize;
  final bool hasError;
  final ValueChanged<String> onChanged;

  @override
  State<OtpCodeInput> createState() => _OtpCodeInputState();
}

class _OtpCodeInputState extends State<OtpCodeInput> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List<TextEditingController>.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    _focusNodes = List<FocusNode>.generate(
      widget.length,
      (index) => FocusNode()..addListener(() => setState(() {})),
    );
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _notifyCode() {
    final code = _controllers.map((c) => c.text).join();
    widget.onChanged(code);
  }

  void _onDigitChanged(int index, String value) {
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp('[^0-9]'), '');
      for (var i = 0; i < widget.length; i++) {
        _controllers[i].text = i < digits.length ? digits[i] : '';
      }
      final nextIndex =
          digits.length >= widget.length ? widget.length - 1 : digits.length;
      _focusNodes[nextIndex].requestFocus();
      _notifyCode();
      return;
    }

    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    _notifyCode();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List<Widget>.generate(widget.length, (index) {
          final isFocused = _focusNodes[index].hasFocus;
          final borderColor = widget.hasError
              ? AppColors.error
              : (isFocused ? AppColors.primary : AppColors.border);
          final borderWidth = isFocused && !widget.hasError ? 1.5 : 1.0;

          return Padding(
            padding: EdgeInsetsDirectional.only(
              end: index < widget.length - 1 ? 16.w : 0,
            ),
            child: SizedBox(
              width: widget.boxSize.w,
              height: widget.boxSize.w,
              child: TextField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                maxLength: 1,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (value) => _onDigitChanged(index, value),
                style: TextStyle(
                  fontSize: (widget.boxSize * 0.375).sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  counterText: '',
                  hintText: '0',
                  hintStyle: TextStyle(
                    fontSize: (widget.boxSize * 0.375).sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.otpPlaceholder,
                  ),
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular((widget.boxSize * 0.1875).r),
                    borderSide: BorderSide(
                      color: borderColor,
                      width: borderWidth,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular((widget.boxSize * 0.1875).r),
                    borderSide: BorderSide(
                      color: borderColor,
                      width: borderWidth,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular((widget.boxSize * 0.1875).r),
                    borderSide: BorderSide(
                      color:
                          widget.hasError ? AppColors.error : AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
