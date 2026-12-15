import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/widgets/approval_application_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';

/// All, then one chip per application status.
class ApprovalStatusChips extends StatelessWidget {
  const ApprovalStatusChips({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final ApprovalStatus? selected;
  final ValueChanged<ApprovalStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: <Widget>[
        SelectablePillChip(
          label: l10n.filterAll,
          isSelected: selected == null,
          onTap: () => onSelected(null),
        ),
        for (final status in ApprovalStatus.values)
          SelectablePillChip(
            label: approvalStatusLabel(l10n, status),
            isSelected: selected == status,
            onTap: () => onSelected(status),
          ),
      ],
    );
  }
}
