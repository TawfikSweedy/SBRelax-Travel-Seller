import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';

/// Step 1: who is listing the car. Nothing to fill in.
class PartnerInfoStep extends StatelessWidget {
  const PartnerInfoStep({super.key, this.partner});

  final PartnerInfo? partner;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final info = partner;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.partnerDetailsTitle,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 16.h),
        if (info != null) ...<Widget>[
          PartnerCard(partner: info),
          SizedBox(height: 16.h),
        ],
        InfoNoteCard(
          icon: Icons.verified_user_outlined,
          title: l10n.fleetPartnershipTitle,
          message: l10n.fleetPartnershipMessage,
        ),
      ],
    );
  }
}
