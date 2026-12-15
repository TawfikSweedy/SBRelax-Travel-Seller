import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/bordered_text_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/labeled_input.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/radio_option_tile.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// One option of an [AdminDecisionSection].
class DecisionOption<T> {
  const DecisionOption({
    required this.value,
    required this.label,
    required this.description,
  });

  final T value;
  final String label;
  final String description;
}

/// "Administrative Decision": described radio options and a notes field.
class AdminDecisionSection<T> extends StatefulWidget {
  const AdminDecisionSection({
    required this.options,
    required this.selected,
    required this.notesLabel,
    required this.initialNotes,
    required this.onSelected,
    required this.onNotesChanged,
    this.notesError,
    super.key,
  });

  final List<DecisionOption<T>> options;
  final T? selected;
  final String notesLabel;
  final String initialNotes;
  final ValueChanged<T> onSelected;
  final ValueChanged<String> onNotesChanged;

  /// Red message under the notes field.
  final String? notesError;

  @override
  State<AdminDecisionSection<T>> createState() =>
      _AdminDecisionSectionState<T>();
}

class _AdminDecisionSectionState<T> extends State<AdminDecisionSection<T>> {
  late final TextEditingController _notes =
      TextEditingController(text: widget.initialNotes);

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final error = widget.notesError;

    return SectionCard(
      title: context.l10n.administrativeDecisionTitle,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (final (i, option) in widget.options.indexed) ...<Widget>[
              if (i > 0) SizedBox(height: 8.h),
              RadioOptionTile(
                label: option.label,
                description: option.description,
                isSelected: widget.selected == option.value,
                onTap: () => widget.onSelected(option.value),
              ),
            ],
          ],
        ),
        LabeledInput(
          label: widget.notesLabel,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              BorderedTextField(
                controller: _notes,
                onChanged: widget.onNotesChanged,
                height: 80,
                label: widget.notesLabel,
              ),
              if (error != null) ...<Widget>[
                SizedBox(height: 6.h),
                Text(
                  error,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppColors.error,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
