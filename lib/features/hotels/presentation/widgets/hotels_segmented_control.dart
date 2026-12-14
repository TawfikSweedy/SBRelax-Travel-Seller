import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/segment_tab.dart';

enum HotelsTab { portfolio, inventory }

class HotelsSegmentedControl extends StatelessWidget {
  const HotelsSegmentedControl({
    required this.selected,
    required this.hotelsCount,
    required this.onChanged,
    super.key,
  });

  final HotelsTab selected;
  final int hotelsCount;
  final ValueChanged<HotelsTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsetsDirectional.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.segmentTrack,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: SegmentTab(
                label: l10n.hotelsPortfolioTab,
                tag: hotelsCount.toString(),
                isSelected: selected == HotelsTab.portfolio,
                onTap: () => onChanged(HotelsTab.portfolio),
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: SegmentTab(
                label: l10n.hotelsInventoryTab,
                tag: l10n.liveSyncTag,
                isSelected: selected == HotelsTab.inventory,
                onTap: () => onChanged(HotelsTab.inventory),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
