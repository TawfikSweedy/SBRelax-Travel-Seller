import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_listings_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/bordered_text_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/radio_option_tile.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/section_card.dart';

/// "Administration decision": one radio per status plus a notes box.
class CarDecisionSection extends StatefulWidget {
  const CarDecisionSection({
    required this.selected,
    required this.initialNotes,
    required this.onSelected,
    required this.onNotesChanged,
    this.notesError,
    super.key,
  });

  final CarListingStatus? selected;
  final String initialNotes;
  final ValueChanged<CarListingStatus> onSelected;
  final ValueChanged<String> onNotesChanged;

  /// Red message under the notes box.
  final String? notesError;

  @override
  State<CarDecisionSection> createState() => _CarDecisionSectionState();
}

class _CarDecisionSectionState extends State<CarDecisionSection> {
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
    final error = widget.notesError;

    return SectionCard(
      title: l10n.administrationDecisionTitle,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (final (i, status)
                in CarListingStatus.values.indexed) ...<Widget>[
              if (i > 0) SizedBox(height: 8.h),
              RadioOptionTile(
                label: carStatusLabel(l10n, status),
                isSelected: widget.selected == status,
                onTap: () => widget.onSelected(status),
              ),
            ],
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            BorderedTextField(
              controller: _notes,
              onChanged: widget.onNotesChanged,
              height: 80,
              hint: l10n.adminNotesOrRejectionHint,
              label: l10n.adminNotesOrRejectionHint,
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
      ],
    );
  }
}
