import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_labels.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';

class CarAttributeFilters {
  const CarAttributeFilters({this.transmission, this.fuelType});

  final CarTransmission? transmission;
  final CarFuelType? fuelType;
}

/// Returns the chosen filters, or null when dismissed.
Future<CarAttributeFilters?> showCarsFilterSheet(
  BuildContext context, {
  required CarAttributeFilters initial,
}) {
  return showModalBottomSheet<CarAttributeFilters>(
    context: context,
    backgroundColor: AppColors.white,
    showDragHandle: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
    ),
    builder: (_) => _CarsFilterSheet(initial: initial),
  );
}

class _CarsFilterSheet extends StatefulWidget {
  const _CarsFilterSheet({required this.initial});

  final CarAttributeFilters initial;

  @override
  State<_CarsFilterSheet> createState() => _CarsFilterSheetState();
}

class _CarsFilterSheetState extends State<_CarsFilterSheet> {
  late CarTransmission? _transmission = widget.initial.transmission;
  late CarFuelType? _fuel = widget.initial.fuelType;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.filterVehiclesTitle,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.secondary,
              ),
            ),
            SizedBox(height: 16.h),
            _Section<CarTransmission>(
              title: l10n.transmissionLabel,
              anyLabel: l10n.filterAny,
              values: CarTransmission.values,
              labelOf: (t) => t.label(l10n),
              selected: _transmission,
              onSelected: (v) => setState(() => _transmission = v),
            ),
            SizedBox(height: 16.h),
            _Section<CarFuelType>(
              title: l10n.fuelTypeLabel,
              anyLabel: l10n.filterAny,
              values: CarFuelType.values,
              labelOf: (f) => f.label(l10n),
              selected: _fuel,
              onSelected: (v) => setState(() => _fuel = v),
            ),
            SizedBox(height: 24.h),
            Row(
              children: <Widget>[
                Expanded(
                  child: SizedBox(
                    height: 40.h,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context)
                          .pop(const CarAttributeFilters()),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.secondary,
                        side: const BorderSide(color: AppColors.secondary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        l10n.resetFiltersButton,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: NavyActionButton(
                    label: l10n.applyFiltersButton,
                    onPressed: () => Navigator.of(context).pop(
                      CarAttributeFilters(
                        transmission: _transmission,
                        fuelType: _fuel,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section<T> extends StatelessWidget {
  const _Section({
    required this.title,
    required this.anyLabel,
    required this.values,
    required this.labelOf,
    required this.selected,
    required this.onSelected,
  });

  final String title;
  final String anyLabel;
  final List<T> values;
  final String Function(T value) labelOf;
  final T? selected;
  final ValueChanged<T?> onSelected;

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, T? value) {
      final isSelected = selected == value;
      return ChoiceChip(
        label: Text(label),
        selected: isSelected,
        showCheckmark: false,
        onSelected: (_) => onSelected(value),
        backgroundColor: AppColors.white,
        selectedColor: AppColors.secondary,
        side: BorderSide(
          color: isSelected ? AppColors.secondary : AppColors.border,
        ),
        shape: const StadiumBorder(),
        labelStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppColors.white : AppColors.textDark,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: <Widget>[
            chip(anyLabel, null),
            for (final value in values) chip(labelOf(value), value),
          ],
        ),
      ],
    );
  }
}
