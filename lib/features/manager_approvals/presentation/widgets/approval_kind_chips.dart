import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';

/// All / E-Visas / Business Setup.
class ApprovalKindChips extends StatelessWidget {
  const ApprovalKindChips({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final ApprovalKind? selected;
  final ValueChanged<ApprovalKind?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final options = <(ApprovalKind?, String)>[
      (null, l10n.filterAll),
      (ApprovalKind.eVisa, l10n.moduleEVisas),
      (ApprovalKind.businessSetup, l10n.moduleBusinessSetup),
    ];

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: <Widget>[
        for (final (kind, label) in options)
          SelectablePillChip(
            label: label,
            isSelected: selected == kind,
            onTap: () => onSelected(kind),
          ),
      ],
    );
  }
}
