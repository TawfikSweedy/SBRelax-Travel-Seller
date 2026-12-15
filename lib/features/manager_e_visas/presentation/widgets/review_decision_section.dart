import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/bordered_text_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/radio_option_tile.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// Status radio list and the reviewer's notes.
class ReviewDecisionSection extends StatefulWidget {
  const ReviewDecisionSection({
    required this.selected,
    required this.initialNotes,
    required this.onStatusSelected,
    required this.onNotesChanged,
    super.key,
  });

  final ApprovalStatus? selected;
  final String initialNotes;
  final ValueChanged<ApprovalStatus> onStatusSelected;
  final ValueChanged<String> onNotesChanged;

  @override
  State<ReviewDecisionSection> createState() => _ReviewDecisionSectionState();
}

class _ReviewDecisionSectionState extends State<ReviewDecisionSection> {
  late final TextEditingController _notes =
      TextEditingController(text: widget.initialNotes);

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SectionCard(
      title: l10n.reviewVerificationTitle,
      children: <Widget>[
        Text(
          l10n.setApplicationStatus,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
            height: 1.2,
          ),
        ),
        for (final status in ApprovalStatus.values)
          RadioOptionTile(
            label: approvalStatusLabel(l10n, status),
            isSelected: widget.selected == status,
            onTap: () => widget.onStatusSelected(status),
          ),
        Text(
          l10n.reviewerNotesLabel,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
        BorderedTextField(
          controller: _notes,
          onChanged: widget.onNotesChanged,
          height: 80,
          label: l10n.reviewerNotesLabel,
        ),
      ],
    );
  }
}
