import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// Pill that turns teal when selected.
class OptionChip extends StatelessWidget {
  const OptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
    this.hasError = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(28.r);
    return Material(
      color: selected ? AppColors.primary : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: selected
            ? BorderSide.none
            : BorderSide(
                color: hasError ? AppColors.destructive : AppColors.border,
              ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        // No alignment here: it would stretch the chip across the Wrap.
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: label.length < 3 ? 14.w : 10.w,
            vertical: 5.h,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              height: 1.3,
              color: selected ? AppColors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

/// A wrap of [OptionChip]s. Use [isSelected] for one or many choices.
class OptionChipGroup<T> extends StatelessWidget {
  const OptionChipGroup({
    required this.options,
    required this.labelOf,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.hasError = false,
  });

  final List<T> options;
  final String Function(T option) labelOf;
  final bool Function(T option) isSelected;
  final ValueChanged<T> onTap;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: <Widget>[
        for (final option in options)
          OptionChip(
            label: labelOf(option),
            selected: isSelected(option),
            hasError: hasError,
            onTap: () => onTap(option),
          ),
      ],
    );
  }
}

/// Bordered box that looks like the text fields; for pickers.
class _FieldBox extends StatelessWidget {
  const _FieldBox({
    required this.text,
    required this.isPlaceholder,
    required this.trailing,
    required this.onTap,
    required this.hasError,
  });

  final String text;
  final bool isPlaceholder;
  final Widget trailing;
  final VoidCallback? onTap;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: hasError ? AppColors.destructive : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: 40.h,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: onTap == null
                        ? AppColors.border
                        : isPlaceholder
                            ? AppColors.textSecondary
                            : AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

/// A dropdown-looking field that opens a list of [options] in a sheet.
class FormSelectField<T> extends StatelessWidget {
  const FormSelectField({
    required this.options,
    required this.labelOf,
    required this.value,
    required this.hint,
    required this.onChanged,
    super.key,
    this.sheetTitle,
    this.hasError = false,
    this.enabled = true,
  });

  final List<T> options;
  final String Function(T option) labelOf;
  final T? value;
  final String hint;
  final ValueChanged<T> onChanged;
  final String? sheetTitle;
  final bool hasError;
  final bool enabled;

  Future<void> _open(BuildContext context) async {
    final picked = await showModalBottomSheet<T>(
      context: context,
      backgroundColor: AppColors.white,
      showDragHandle: true,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => _OptionsSheet<T>(
        title: sheetTitle,
        options: options,
        labelOf: labelOf,
        selected: value,
      ),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final current = value;
    return _FieldBox(
      text: current == null ? hint : labelOf(current),
      isPlaceholder: current == null,
      hasError: hasError,
      onTap: enabled ? () => _open(context) : null,
      trailing: SvgPicture.asset(
        AssetPaths.hotelsChevronIcon,
        width: 11.w,
        height: 6.w,
      ),
    );
  }
}

class _OptionsSheet<T> extends StatelessWidget {
  const _OptionsSheet({
    required this.title,
    required this.options,
    required this.labelOf,
    required this.selected,
  });

  final String? title;
  final List<T> options;
  final String Function(T option) labelOf;
  final T? selected;

  @override
  Widget build(BuildContext context) {
    final heading = title;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.6,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (heading != null)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 8.h),
                child: Text(
                  heading,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = option == selected;
                  return ListTile(
                    dense: true,
                    title: Text(
                      labelOf(option),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textPrimary,
                      ),
                    ),
                    trailing: isSelected
                        ? const SvgIcon(
                            AssetPaths.reqCheck18,
                            size: 18,
                            color: AppColors.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(option),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// mm/dd/yy field with a date picker.
class FormDateField extends StatelessWidget {
  const FormDateField({
    required this.value,
    required this.hint,
    required this.onChanged,
    super.key,
    this.hasError = false,
  });

  final DateTime? value;
  final String hint;
  final ValueChanged<DateTime> onChanged;
  final bool hasError;

  static final DateFormat _format = DateFormat('MM/dd/yy');

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = value;
    final picked = await showDatePicker(
      context: context,
      initialDate:
          current != null && !current.isBefore(today) ? current : today,
      firstDate: today,
      lastDate: DateTime(now.year + 15),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final current = value;
    return _FieldBox(
      text: current == null ? hint : _format.format(current),
      isPlaceholder: current == null,
      hasError: hasError,
      onTap: () => _pick(context),
      trailing: const SvgIcon(
        AssetPaths.reqCal14,
        size: 18,
        color: AppColors.textSecondary,
      ),
    );
  }
}

/// Whole-number / decimal field with a unit after the value ("%", "KM").
class UnitInput extends StatelessWidget {
  const UnitInput({
    required this.controller,
    required this.hint,
    required this.unit,
    required this.onChanged,
    super.key,
    this.hasError = false,
    this.decimal = true,
  });

  final TextEditingController controller;
  final String hint;
  final String unit;
  final ValueChanged<String> onChanged;
  final bool hasError;
  final bool decimal;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: TextInputType.numberWithOptions(decimal: decimal),
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.allow(
          RegExp(decimal ? '[0-9.,]' : '[0-9]'),
        ),
      ],
      style: formInputTextStyle,
      decoration: formInputDecoration(hint: hint, hasError: hasError).copyWith(
        suffixIcon: Padding(
          padding: EdgeInsetsDirectional.only(end: 12.w, start: 8.w),
          child: Text(
            unit,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        suffixIconConstraints: const BoxConstraints(),
      ),
    );
  }
}

/// White card with a title that folds its content away.
class CollapsibleSection extends StatefulWidget {
  const CollapsibleSection({
    required this.title,
    required this.child,
    super.key,
    this.isRequired = false,
    this.hasError = false,
    this.initiallyExpanded = true,
  });

  final String title;
  final bool isRequired;

  /// Shows a red border and opens the card.
  final bool hasError;
  final bool initiallyExpanded;
  final Widget child;

  @override
  State<CollapsibleSection> createState() => _CollapsibleSectionState();
}

class _CollapsibleSectionState extends State<CollapsibleSection> {
  late bool _expanded = widget.initiallyExpanded || widget.hasError;

  @override
  void didUpdateWidget(covariant CollapsibleSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hasError && !oldWidget.hasError) _expanded = true;
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: radius,
        border: Border.all(
          color: widget.hasError ? AppColors.destructive : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsetsDirectional.all(13.w),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: FormFieldLabel(
                      text: widget.title,
                      isRequired: widget.isRequired,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: SvgPicture.asset(
                      AssetPaths.hotelsChevronIcon,
                      width: 11.w,
                      height: 6.w,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(13.w, 0, 13.w, 13.h),
              child: widget.child,
            ),
        ],
      ),
    );
  }
}
