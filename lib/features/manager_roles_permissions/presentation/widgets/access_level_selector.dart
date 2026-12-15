import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/widgets/roles_formatters.dart';

/// No Access / Read / Write & Reply segments for one module.
class AccessLevelSelector extends StatelessWidget {
  const AccessLevelSelector({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final AccessLevel value;

  /// Null makes it read-only.
  final ValueChanged<AccessLevel>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsetsDirectional.all(3.w),
      decoration: BoxDecoration(
        color: AppColors.segmentTrack,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (final (i, level) in AccessLevel.values.indexed) ...<Widget>[
            if (i > 0) SizedBox(width: 4.w),
            _Segment(
              label: accessLevelLabel(l10n, level),
              color: accessLevelColor(level),
              selected: level == value,
              onTap: onChanged == null ? null : () => onChanged!(level),
            ),
          ],
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(6.r);

    return Semantics(
      selected: selected,
      button: onTap != null,
      child: Material(
        color: selected ? color : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding:
                EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 5.h),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.white : AppColors.textSecondary,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
