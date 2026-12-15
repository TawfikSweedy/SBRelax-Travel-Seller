import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Two-column checklist of the countries an admin may work on.
class AllowedCountriesCard extends StatelessWidget {
  const AllowedCountriesCard({
    required this.countries,
    required this.selectedCodes,
    required this.allSelected,
    required this.onToggle,
    required this.onToggleAll,
    this.errorText,
    super.key,
  });

  final List<AllowedCountryEntity> countries;
  final Set<String> selectedCodes;
  final bool allSelected;

  /// Null makes the card read-only.
  final ValueChanged<String>? onToggle;
  final VoidCallback? onToggleAll;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = <List<AllowedCountryEntity>>[
      for (var i = 0; i < countries.length; i += 2)
        countries.sublist(
          i,
          i + 2 > countries.length ? countries.length : i + 2,
        ),
    ];

    return SettingsCard(
      padding: EdgeInsetsDirectional.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            l10n.allowedCountriesTitle,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.secondary,
              height: 1.2,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            l10n.allowedCountriesHint,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: <Widget>[
              DotBadge(
                label: l10n.selectedCountLabel(selectedCodes.length),
                color: AppColors.secondary,
                background: AppColors.documentTile,
                showDot: false,
              ),
              const Spacer(),
              if (countries.isNotEmpty)
                InkWell(
                  onTap: onToggleAll,
                  borderRadius: BorderRadius.circular(4.r),
                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 2.h),
                    child: Text(
                      allSelected ? l10n.clearAllButton : l10n.selectAllButton,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          for (final row in rows) ...<Widget>[
            SizedBox(height: row == rows.first ? 12.h : 8.h),
            Row(
              children: <Widget>[
                for (final (i, country) in row.indexed) ...<Widget>[
                  if (i > 0) SizedBox(width: 8.w),
                  Expanded(
                    child: _CountryTile(
                      country: country,
                      selected: selectedCodes.contains(country.code),
                      onTap: onToggle == null
                          ? null
                          : () => onToggle!(country.code),
                    ),
                  ),
                ],
                if (row.length == 1) ...<Widget>[
                  SizedBox(width: 8.w),
                  const Expanded(child: SizedBox.shrink()),
                ],
              ],
            ),
          ],
          if (errorText != null) ...<Widget>[
            SizedBox(height: 8.h),
            Text(
              errorText!,
              style: TextStyle(fontSize: 12.sp, color: AppColors.error),
            ),
          ],
        ],
      ),
    );
  }
}

class _CountryTile extends StatelessWidget {
  const _CountryTile({
    required this.country,
    required this.selected,
    required this.onTap,
  });

  final AllowedCountryEntity country;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);
    final label = '${country.name} ${country.code}';

    return Semantics(
      checked: selected,
      child: Material(
        color: selected ? AppColors.primaryLight : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: selected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 10.w,
              vertical: 8.h,
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 16.w,
                  height: 16.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primary : AppColors.white,
                    borderRadius: BorderRadius.circular(4.r),
                    border: selected
                        ? null
                        : Border.all(color: AppColors.otpPlaceholder),
                  ),
                  child: selected
                      ? const SvgIcon(
                          AssetPaths.managerCheck16,
                          size: 11,
                          color: AppColors.white,
                        )
                      : null,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    // Line up with the other rows, whatever the name's own script.
                    textAlign: Directionality.of(context) == TextDirection.rtl
                        ? TextAlign.right
                        : TextAlign.left,
                    textDirection: Bidi.detectRtlDirectionality(country.name)
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                      color: AppColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
