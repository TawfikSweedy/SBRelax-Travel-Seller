import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Opens the "Target Country" sheet; applying it changes the filter for the
/// whole Manager app.
Future<void> openTargetCountrySheet(BuildContext context) async {
  final bloc = context.read<TargetCountryBloc>();
  if (bloc.state.status != TargetCountriesStatus.loaded) {
    bloc.add(const LoadTargetCountries());
  }
  final picked = await showModalBottomSheet<({String? code})>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    barrierColor: Colors.black.withValues(alpha: 0.4),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (_) => BlocProvider<TargetCountryBloc>.value(
      value: bloc,
      child: TargetCountrySheet(initialCode: bloc.state.selectedCode),
    ),
  );
  if (picked != null) bloc.add(TargetCountrySelected(picked.code));
}

class TargetCountrySheet extends StatefulWidget {
  const TargetCountrySheet({required this.initialCode, super.key});

  final String? initialCode;

  @override
  State<TargetCountrySheet> createState() => _TargetCountrySheetState();
}

class _TargetCountrySheetState extends State<TargetCountrySheet> {
  /// Only applied when "Apply filters" is tapped.
  late String? _code = widget.initialCode;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 16.h),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.otpPlaceholder,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                l10n.targetCountryTitle,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 12.h),
              Flexible(
                child: BlocBuilder<TargetCountryBloc, TargetCountryState>(
                  builder: _options,
                ),
              ),
              SizedBox(height: 12.h),
              SizedBox(
                height: 40.h,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop((code: _code)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    l10n.applyFiltersFullButton,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _options(BuildContext context, TargetCountryState state) {
    final l10n = context.l10n;
    final rows = <Widget>[
      _CountryOption(
        label: l10n.allCountries,
        selected: _code == null,
        onTap: () => setState(() => _code = null),
      ),
      for (final country in state.countries)
        _CountryOption(
          label: country.name,
          selected: _code == country.code,
          onTap: () => setState(() => _code = country.code),
        ),
    ];

    final Widget? footer = switch (state.status) {
      TargetCountriesStatus.initial || TargetCountriesStatus.loading => Padding(
          padding: EdgeInsetsDirectional.symmetric(vertical: 16.h),
          child: const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        ),
      TargetCountriesStatus.failure => Row(
          children: <Widget>[
            Expanded(
              child: Text(
                state.errorMessage ?? l10n.errorTitle,
                style: TextStyle(fontSize: 13.sp, color: AppColors.error),
              ),
            ),
            TextButton(
              onPressed: () => context
                  .read<TargetCountryBloc>()
                  .add(const LoadTargetCountries()),
              child: Text(l10n.retry),
            ),
          ],
        ),
      TargetCountriesStatus.loaded => null,
    };

    return ListView.separated(
      shrinkWrap: true,
      itemCount: rows.length + (footer == null ? 0 : 1),
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, i) => i < rows.length ? rows[i] : footer!,
    );
  }
}

class _CountryOption extends StatelessWidget {
  const _CountryOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);

    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.choiceSelected : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: selected ? AppColors.secondary : AppColors.border,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 11.h,
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    label,
                    textDirection: Bidi.detectRtlDirectionality(label)
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    // Line up with the other rows, whatever the name's own script.
                    textAlign: Directionality.of(context) == TextDirection.rtl
                        ? TextAlign.right
                        : TextAlign.left,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                      color: AppColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                ),
                if (selected)
                  const SvgIcon(
                    AssetPaths.managerCheck16,
                    color: AppColors.secondary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
