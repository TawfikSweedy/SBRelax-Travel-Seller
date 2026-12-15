import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/bordered_text_field.dart';

/// Job title field with the quick preset chips under it.
class JobTitleSection extends StatefulWidget {
  const JobTitleSection({
    required this.jobTitle,
    required this.presets,
    required this.onChanged,
    this.errorText,
    super.key,
  });

  final String jobTitle;
  final List<String> presets;

  /// Null makes the field and chips read-only.
  final ValueChanged<String>? onChanged;
  final String? errorText;

  @override
  State<JobTitleSection> createState() => _JobTitleSectionState();
}

class _JobTitleSectionState extends State<JobTitleSection> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.jobTitle);

  @override
  void didUpdateWidget(JobTitleSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A preset tap changes the title from outside the field.
    if (widget.jobTitle != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.jobTitle,
        selection: TextSelection.collapsed(offset: widget.jobTitle.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final onChanged = widget.onChanged;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.jobTitleLabel,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 8.h),
        BorderedTextField(
          controller: _controller,
          label: l10n.jobTitleLabel,
          hint: l10n.jobTitleHint,
          readOnly: onChanged == null,
          onChanged: onChanged,
        ),
        if (widget.errorText != null) ...<Widget>[
          SizedBox(height: 6.h),
          Text(
            widget.errorText!,
            style: TextStyle(fontSize: 12.sp, color: AppColors.error),
          ),
        ],
        if (widget.presets.isNotEmpty) ...<Widget>[
          SizedBox(height: 16.h),
          Text(
            l10n.quickPresetsLabel,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
          SizedBox(height: 6.h),
          Wrap(
            spacing: 6.w,
            runSpacing: 8.h,
            children: <Widget>[
              for (final preset in widget.presets)
                _PresetChip(
                  label: preset,
                  onTap: onChanged == null ? null : () => onChanged(preset),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20.r);

    return Material(
      color: AppColors.surfaceMuted,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 4.h),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textDark,
              height: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
