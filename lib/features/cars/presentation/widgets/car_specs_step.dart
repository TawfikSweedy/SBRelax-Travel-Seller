import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_labels.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/location_map_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/location_sheet.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_choice_widgets.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// Step 2: what the car is, what it costs and how it is handed over.
class CarSpecsStep extends StatefulWidget {
  const CarSpecsStep({super.key});

  @override
  State<CarSpecsStep> createState() => _CarSpecsStepState();
}

class _CarSpecsStepState extends State<CarSpecsStep> {
  late final AddCarState _initial = context.read<AddCarBloc>().state;
  late final TextEditingController _description =
      TextEditingController(text: _initial.description);
  late final TextEditingController _price = _amount(_initial.price);
  late final TextEditingController _weekly = _amount(_initial.weeklyDiscount);
  late final TextEditingController _monthly = _amount(_initial.monthlyDiscount);
  late final TextEditingController _deposit = _amount(_initial.depositAmount);
  late final TextEditingController _mileage = _amount(_initial.mileageLimitKm);

  static TextEditingController _amount(num? value) => TextEditingController(
        text: value == null ? '' : formatListingPrice(value),
      );

  @override
  void dispose() {
    _description.dispose();
    _price.dispose();
    _weekly.dispose();
    _monthly.dispose();
    _deposit.dispose();
    _mileage.dispose();
    super.dispose();
  }

  Future<void> _editLocation(AddCarState state) async {
    final bloc = context.read<AddCarBloc>();
    final result = await showLocationSheet(
      context,
      title: context.l10n.carLocationTitle,
      initial: ListingLocation(
        city: state.city,
        country: state.country,
        address: state.address,
      ),
    );
    if (result == null) return;
    bloc.add(
      AddCarLocationChanged(
        city: result.city,
        country: result.country,
        address: result.address,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    final bloc = context.read<AddCarBloc>();

    return BlocBuilder<AddCarBloc, AddCarState>(
      builder: (context, state) {
        final errors = state.showErrors;
        String? choose({required bool invalid}) =>
            errors && invalid ? l10n.chooseOneError : null;
        final gap = SizedBox(height: 12.h);
        final sectionGap = SizedBox(height: 16.h);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.carSpecsTitle,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            sectionGap,
            _IdentitySection(state: state, language: language),
            sectionGap,
            LabeledField(
              label: l10n.descriptionTitle,
              isRequired: true,
              error: errors && state.isDescriptionInvalid
                  ? l10n.requiredField
                  : null,
              child: FormTextInput(
                controller: _description,
                hint: l10n.carDescriptionHint,
                minLines: 4,
                hasError: errors && state.isDescriptionInvalid,
                onChanged: (value) => bloc.add(AddCarDescriptionChanged(value)),
              ),
            ),
            sectionGap,
            _TechnicalSection(state: state),
            sectionGap,
            CollapsibleSection(
              title: l10n.featuresSection,
              child: OptionChipGroup<CatalogItem>(
                options: CarCatalog.features,
                labelOf: (f) => f.label(language),
                isSelected: (f) => state.featureIds.contains(f.id),
                onTap: (f) => bloc.add(AddCarFeatureToggled(f.id)),
              ),
            ),
            sectionGap,
            CollapsibleSection(
              title: l10n.pricingSection,
              isRequired: true,
              hasError: errors && state.isPricingInvalid,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  LabeledField(
                    label: l10n.dailyRentalPriceLabel,
                    isRequired: true,
                    error: errors && state.isPriceInvalid
                        ? l10n.priceInvalidError
                        : null,
                    child: PriceInput(
                      controller: _price,
                      hint: l10n.priceHint,
                      hasError: errors && state.isPriceInvalid,
                      onChanged: (value) => bloc.add(AddCarPriceChanged(value)),
                    ),
                  ),
                  gap,
                  FormFieldLabel(text: l10n.longTermDiscountsLabel),
                  SizedBox(height: 8.h),
                  _SubField(
                    label: l10n.weeklyDiscountLabel,
                    error: errors && state.isWeeklyDiscountInvalid
                        ? l10n.percentInvalidError
                        : null,
                    child: UnitInput(
                      controller: _weekly,
                      hint: l10n.percentHint,
                      unit: '%',
                      hasError: errors && state.isWeeklyDiscountInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarWeeklyDiscountChanged(value)),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  _SubField(
                    label: l10n.monthlyDiscountLabel,
                    error: errors && state.isMonthlyDiscountInvalid
                        ? l10n.percentInvalidError
                        : null,
                    child: UnitInput(
                      controller: _monthly,
                      hint: l10n.percentHint,
                      unit: '%',
                      hasError: errors && state.isMonthlyDiscountInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarMonthlyDiscountChanged(value)),
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.securityDepositLabel,
                    isRequired: true,
                    error: choose(invalid: state.isDepositChoiceInvalid),
                    child: _YesNoChips(
                      yesLabel: l10n.depositRequiredOption,
                      noLabel: l10n.noDepositOption,
                      value: state.depositRequired,
                      hasError: errors && state.isDepositChoiceInvalid,
                      onChanged: (v) =>
                          bloc.add(AddCarDepositRequiredChanged(value: v)),
                    ),
                  ),
                  if (state.depositRequired ?? false) ...<Widget>[
                    gap,
                    _SubField(
                      label: l10n.depositAmountLabel,
                      error: errors && state.isDepositAmountInvalid
                          ? l10n.amountInvalidError
                          : null,
                      child: PriceInput(
                        controller: _deposit,
                        hint: l10n.priceHint,
                        hasError: errors && state.isDepositAmountInvalid,
                        onChanged: (value) =>
                            bloc.add(AddCarDepositAmountChanged(value)),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: _SubField(
                            label: l10n.refundMethodLabel,
                            error: choose(invalid: state.isRefundMethodInvalid),
                            child: _CatalogSelect(
                              items: CarCatalog.refundMethods,
                              selectedId: state.refundMethodId,
                              title: l10n.refundMethodLabel,
                              hasError: errors && state.isRefundMethodInvalid,
                              onChanged: (value) =>
                                  bloc.add(AddCarRefundMethodChanged(value)),
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: _SubField(
                            label: l10n.refundTimelineLabel,
                            error:
                                choose(invalid: state.isRefundTimelineInvalid),
                            child: _CatalogSelect(
                              items: CarCatalog.refundTimelines,
                              selectedId: state.refundTimelineId,
                              title: l10n.refundTimelineLabel,
                              hasError: errors && state.isRefundTimelineInvalid,
                              onChanged: (value) =>
                                  bloc.add(AddCarRefundTimelineChanged(value)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  gap,
                  LabeledField(
                    label: l10n.mileageLimitLabel,
                    isRequired: true,
                    error: choose(invalid: state.isMileageChoiceInvalid),
                    child: _YesNoChips(
                      yesLabel: l10n.unlimitedKmOption,
                      noLabel: l10n.limitedKmOption,
                      value: state.unlimitedMileage,
                      hasError: errors && state.isMileageChoiceInvalid,
                      onChanged: (v) =>
                          bloc.add(AddCarUnlimitedMileageChanged(value: v)),
                    ),
                  ),
                  if (state.unlimitedMileage == false) ...<Widget>[
                    SizedBox(height: 8.h),
                    UnitInput(
                      controller: _mileage,
                      hint: l10n.kmPerDayHint,
                      unit: 'KM',
                      decimal: false,
                      hasError: errors && state.isMileageLimitInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarMileageLimitChanged(value)),
                    ),
                    if (errors && state.isMileageLimitInvalid)
                      FormErrorText(l10n.amountInvalidError),
                  ],
                ],
              ),
            ),
            sectionGap,
            CollapsibleSection(
              title: l10n.chauffeurSection,
              isRequired: true,
              hasError: errors && state.isChauffeurInvalid,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _YesNoChips(
                    yesLabel: l10n.chauffeurOption,
                    noLabel: l10n.selfDriveOption,
                    yesFirst: false,
                    value: state.withChauffeur,
                    hasError: errors && state.isChauffeurInvalid,
                    onChanged: (v) =>
                        bloc.add(AddCarChauffeurChanged(value: v)),
                  ),
                  if (errors && state.isChauffeurInvalid)
                    FormErrorText(l10n.chooseOneError),
                ],
              ),
            ),
            sectionGap,
            CollapsibleSection(
              title: l10n.handoverSection,
              isRequired: true,
              hasError: errors && state.isHandoverInvalid,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (final option in CarCatalog.pickupOptions)
                    Padding(
                      padding: EdgeInsetsDirectional.only(bottom: 10.h),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FormCheckbox(
                          label: option.label(language),
                          value: state.pickupOptionIds.contains(option.id),
                          onChanged: () =>
                              bloc.add(AddCarPickupOptionToggled(option.id)),
                        ),
                      ),
                    ),
                  if (errors && state.isPickupInvalid)
                    FormErrorText(l10n.pickupRequiredError),
                  if (state.offersDelivery) ...<Widget>[
                    SizedBox(height: 4.h),
                    _SubField(
                      label: l10n.deliveryFeeTypeLabel,
                      error: choose(invalid: state.isDeliveryFeeInvalid),
                      child: _CatalogSelect(
                        items: CarCatalog.deliveryFeeTypes,
                        selectedId: state.deliveryFeeTypeId,
                        title: l10n.deliveryFeeTypeLabel,
                        hasError: errors && state.isDeliveryFeeInvalid,
                        onChanged: (value) =>
                            bloc.add(AddCarDeliveryFeeTypeChanged(value)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            sectionGap,
            LabeledField(
              label: l10n.carLocationLabel,
              isRequired: true,
              error: errors && state.isLocationInvalid
                  ? l10n.locationRequiredError
                  : null,
              child: LocationMapField(
                onTap: () => _editLocation(state),
                hint: l10n.setLocationHint,
                showHint: !errors,
                address: state.isLocationInvalid
                    ? null
                    : '${state.address}, ${state.city}, ${state.country}',
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Brand, model, year, the composed title and the category.
class _IdentitySection extends StatelessWidget {
  const _IdentitySection({required this.state, required this.language});

  final AddCarState state;
  final String language;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddCarBloc>();
    final errors = state.showErrors;
    final brand = CarCatalog.brand(state.brandId);
    final title = state.displayTitle;
    String? required({required bool invalid}) =>
        errors && invalid ? l10n.requiredField : null;

    return CollapsibleSection(
      title: l10n.carIdentitySection,
      isRequired: true,
      hasError: errors && state.isIdentityInvalid,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _SubField(
            label: l10n.carBrandLabel,
            isRequired: true,
            error: required(invalid: state.isBrandInvalid),
            child: FormSelectField<CarBrand>(
              options: CarCatalog.brands,
              labelOf: (b) => b.item.label(language),
              value: brand,
              hint: l10n.selectHint,
              sheetTitle: l10n.carBrandLabel,
              hasError: errors && state.isBrandInvalid,
              onChanged: (b) => bloc.add(AddCarBrandChanged(b.id)),
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: _SubField(
                  label: l10n.carModelLabel,
                  isRequired: true,
                  error: required(invalid: state.isModelInvalid),
                  child: FormSelectField<CatalogItem>(
                    options: brand?.models ?? const <CatalogItem>[],
                    labelOf: (m) => m.label(language),
                    value: CarCatalog.model(state.brandId, state.modelId),
                    hint: brand == null
                        ? l10n.chooseBrandFirstHint
                        : l10n.selectHint,
                    sheetTitle: l10n.carModelLabel,
                    enabled: brand != null,
                    hasError: errors && state.isModelInvalid,
                    onChanged: (m) => bloc.add(AddCarModelChanged(m.id)),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _SubField(
                  label: l10n.carYearLabel,
                  isRequired: true,
                  error: required(invalid: state.isYearInvalid),
                  child: FormSelectField<int>(
                    options: CarCatalog.years(),
                    labelOf: (y) => '$y',
                    value: state.year,
                    hint: l10n.selectHint,
                    sheetTitle: l10n.carYearLabel,
                    hasError: errors && state.isYearInvalid,
                    onChanged: (value) => bloc.add(AddCarYearChanged(value)),
                  ),
                ),
              ),
            ],
          ),
          if (title.isNotEmpty) ...<Widget>[
            SizedBox(height: 12.h),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.w,
                  vertical: 5.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.uploadSurface,
                  borderRadius: BorderRadius.circular(28.r),
                ),
                child: Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(text: '${l10n.carDisplayTitleLabel} '),
                      TextSpan(
                        text: title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  style: TextStyle(fontSize: 12.sp, color: AppColors.textDark),
                ),
              ),
            ),
          ],
          SizedBox(height: 12.h),
          _SubField(
            label: l10n.vehicleCategoryLabel,
            isRequired: true,
            error:
                errors && state.isCategoryInvalid ? l10n.chooseOneError : null,
            child: OptionChipGroup<CatalogItem>(
              options: CarCatalog.categories,
              labelOf: (c) => c.label(language),
              isSelected: (c) => c.id == state.categoryId,
              hasError: errors && state.isCategoryInvalid,
              onTap: (c) => bloc.add(AddCarCategoryChanged(c.id)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Transmission, doors, seats, drive, luggage and fuel.
class _TechnicalSection extends StatelessWidget {
  const _TechnicalSection({required this.state});

  final AddCarState state;

  static const List<CarFuelType> _fuelOrder = <CarFuelType>[
    CarFuelType.petrol,
    CarFuelType.diesel,
    CarFuelType.electric,
    CarFuelType.hybrid,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddCarBloc>();
    final errors = state.showErrors;
    final gap = SizedBox(height: 12.h);
    String? choose({required bool invalid}) =>
        errors && invalid ? l10n.chooseOneError : null;

    return CollapsibleSection(
      title: l10n.technicalSpecsSection,
      isRequired: true,
      hasError: errors && state.isTechnicalInvalid,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _SubField(
            label: l10n.transmissionLabel,
            isRequired: true,
            error: choose(invalid: state.isTransmissionInvalid),
            child: OptionChipGroup<CarTransmission>(
              options: CarTransmission.values,
              labelOf: (t) => t.label(l10n),
              isSelected: (t) => t == state.transmission,
              hasError: errors && state.isTransmissionInvalid,
              onTap: (value) => bloc.add(AddCarTransmissionChanged(value)),
            ),
          ),
          gap,
          _SubField(
            label: l10n.doorsLabel,
            isRequired: true,
            error: choose(invalid: state.isDoorsInvalid),
            child: OptionChipGroup<int>(
              options: CarCatalog.doorOptions,
              labelOf: (n) => '$n',
              isSelected: (n) => n == state.doors,
              hasError: errors && state.isDoorsInvalid,
              onTap: (value) => bloc.add(AddCarDoorsChanged(value)),
            ),
          ),
          gap,
          _SubField(
            label: l10n.seatsLabel,
            isRequired: true,
            error: choose(invalid: state.isSeatsInvalid),
            child: OptionChipGroup<int>(
              options: CarCatalog.seatOptions,
              labelOf: (n) => '$n',
              isSelected: (n) => n == state.seats,
              hasError: errors && state.isSeatsInvalid,
              onTap: (value) => bloc.add(AddCarSeatsChanged(value)),
            ),
          ),
          gap,
          _SubField(
            label: l10n.driveSystemLabel,
            isRequired: true,
            error: choose(invalid: state.isDriveInvalid),
            child: OptionChipGroup<CarDriveSystem>(
              options: CarDriveSystem.values,
              labelOf: (d) => d.label(l10n),
              isSelected: (d) => d == state.driveSystem,
              hasError: errors && state.isDriveInvalid,
              onTap: (value) => bloc.add(AddCarDriveSystemChanged(value)),
            ),
          ),
          gap,
          FormFieldLabel(text: l10n.luggageCapacityLabel, fontSize: 13),
          SizedBox(height: 8.h),
          _BagsCounter(
            label: l10n.largeSuitcasesLabel,
            value: state.largeBags,
            onChanged: (value) => bloc.add(AddCarLargeBagsChanged(value)),
          ),
          SizedBox(height: 8.h),
          _BagsCounter(
            label: l10n.smallBagsLabel,
            value: state.smallBags,
            onChanged: (value) => bloc.add(AddCarSmallBagsChanged(value)),
          ),
          gap,
          _SubField(
            label: l10n.fuelPowerTypeLabel,
            isRequired: true,
            error: choose(invalid: state.isFuelInvalid),
            child: OptionChipGroup<CarFuelType>(
              options: _fuelOrder,
              labelOf: (f) => f.label(l10n),
              isSelected: (f) => f == state.fuelType,
              hasError: errors && state.isFuelInvalid,
              onTap: (value) => bloc.add(AddCarFuelTypeChanged(value)),
            ),
          ),
        ],
      ),
    );
  }
}

class _BagsCounter extends StatelessWidget {
  const _BagsCounter({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
        ),
        SizedBox(height: 4.h),
        CounterField(
          large: true,
          value: '$value',
          onDecrement: value > 0 ? () => onChanged(-1) : null,
          onIncrement: () => onChanged(1),
        ),
      ],
    );
  }
}

/// Smaller label for a field inside a section card.
class _SubField extends StatelessWidget {
  const _SubField({
    required this.label,
    required this.child,
    this.isRequired = false,
    this.error,
  });

  final String label;
  final bool isRequired;
  final Widget child;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final message = error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FormFieldLabel(text: label, isRequired: isRequired, fontSize: 13),
        SizedBox(height: 6.h),
        child,
        if (message != null) FormErrorText(message),
      ],
    );
  }
}

/// Two chips for a yes / no question. [yesFirst] false puts "no" first.
class _YesNoChips extends StatelessWidget {
  const _YesNoChips({
    required this.yesLabel,
    required this.noLabel,
    required this.value,
    required this.onChanged,
    this.hasError = false,
    this.yesFirst = true,
  });

  final String yesLabel;
  final String noLabel;
  final bool? value;
  final ValueChanged<bool> onChanged;
  final bool hasError;
  final bool yesFirst;

  @override
  Widget build(BuildContext context) {
    return OptionChipGroup<bool>(
      options: yesFirst ? const <bool>[true, false] : const <bool>[false, true],
      labelOf: (v) => v ? yesLabel : noLabel,
      isSelected: (v) => v == value,
      hasError: hasError,
      onTap: onChanged,
    );
  }
}

class _CatalogSelect extends StatelessWidget {
  const _CatalogSelect({
    required this.items,
    required this.selectedId,
    required this.title,
    required this.onChanged,
    this.hasError = false,
  });

  final List<CatalogItem> items;
  final String? selectedId;
  final String title;
  final ValueChanged<String> onChanged;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final language = Localizations.localeOf(context).languageCode;
    final AppLocalizations l10n = context.l10n;
    return FormSelectField<CatalogItem>(
      options: items,
      labelOf: (i) => i.label(language),
      value: CatalogItem.byId(items, selectedId),
      hint: l10n.selectHint,
      sheetTitle: title,
      hasError: hasError,
      onChanged: (i) => onChanged(i.id),
    );
  }
}
