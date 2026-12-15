import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/widgets/company_request_texts.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/bordered_text_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/labeled_input.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/radio_option_tile.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// "Approved / Completed (APPROVED)": the name plus the system code.
String workflowStatusLabel(AppLocalizations l10n, ApprovalStatus status) {
  final (name, code) = switch (status) {
    ApprovalStatus.submitted => (l10n.approvalSubmitted, 'SUBMITTED'),
    ApprovalStatus.underReview => (l10n.approvalUnderReview, 'UNDER_REVIEW'),
    ApprovalStatus.approved => (l10n.approvedCompleted, 'APPROVED'),
    ApprovalStatus.rejected => (l10n.approvalRejected, 'REJECTED'),
    ApprovalStatus.cancelled => (l10n.approvalCancelled, 'CANCELLED'),
  };
  return '$name ($code)';
}

/// Workflow status radio list and the note the customer sees.
class AdvisorDecisionSection extends StatefulWidget {
  const AdvisorDecisionSection({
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
  State<AdvisorDecisionSection> createState() => _AdvisorDecisionSectionState();
}

class _AdvisorDecisionSectionState extends State<AdvisorDecisionSection> {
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
      title: l10n.advisorDecisionTitle,
      children: <Widget>[
        SubHeading(l10n.workflowStatusLabel),
        Column(
          children: <Widget>[
            for (final status in ApprovalStatus.values) ...<Widget>[
              if (status != ApprovalStatus.values.first) SizedBox(height: 8.h),
              RadioOptionTile(
                label: workflowStatusLabel(l10n, status),
                isSelected: widget.selected == status,
                onTap: () => widget.onStatusSelected(status),
              ),
            ],
          ],
        ),
        HelperText(l10n.workflowStatusHint),
        SubHeading(l10n.customerStatusNoteTitle),
        HelperText(l10n.customerStatusNoteHint),
        LabeledInput(
          label: l10n.advisorNotesLabel,
          child: BorderedTextField(
            controller: _notes,
            onChanged: widget.onNotesChanged,
            height: 80,
            label: l10n.advisorNotesLabel,
          ),
        ),
      ],
    );
  }
}
