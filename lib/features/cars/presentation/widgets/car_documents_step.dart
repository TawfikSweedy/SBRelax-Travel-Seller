import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/document_upload_box.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_choice_widgets.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// Step 3: registration and insurance papers, for the review team only.
class CarDocumentsStep extends StatefulWidget {
  const CarDocumentsStep({
    super.key,
    this.pickDocument = pickDocumentFromDevice,
  });

  final DocumentPicker pickDocument;

  @override
  State<CarDocumentsStep> createState() => _CarDocumentsStepState();
}

class _CarDocumentsStepState extends State<CarDocumentsStep> {
  late final AddCarState _initial = context.read<AddCarBloc>().state;
  late final TextEditingController _plate =
      TextEditingController(text: _initial.plateNumber);
  late final TextEditingController _chassis =
      TextEditingController(text: _initial.chassisNumber);
  late final TextEditingController _insurer =
      TextEditingController(text: _initial.insuranceCompany);

  @override
  void dispose() {
    _plate.dispose();
    _chassis.dispose();
    _insurer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    final bloc = context.read<AddCarBloc>();

    return BlocBuilder<AddCarBloc, AddCarState>(
      builder: (context, state) {
        final errors = state.showErrors;
        String? required({required bool invalid}) =>
            errors && invalid ? l10n.requiredField : null;
        String? missingFile({required bool invalid}) =>
            errors && invalid ? l10n.documentRequiredError : null;

        Widget upload(CarDocumentSlot slot, String hint, bool invalid) =>
            DocumentUploadBox(
              hint: hint,
              path: state.document(slot),
              pick: widget.pickDocument,
              hasError: errors && invalid,
              onChanged: (path) => bloc.add(AddCarDocumentChanged(slot, path)),
            );

        final gap = SizedBox(height: 12.h);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.officialDocsTitle,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16.h),
            InfoNoteCard(
              icon: Icons.lock_outline,
              title: l10n.confidentialDocsTitle,
              message: l10n.confidentialDocsMessage,
            ),
            SizedBox(height: 16.h),
            CollapsibleSection(
              title: l10n.registrationVinSection,
              isRequired: true,
              hasError:
                  errors && (state.isPlateInvalid || state.isChassisInvalid),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  LabeledField(
                    label: l10n.plateNumberLabel,
                    isRequired: true,
                    error: required(invalid: state.isPlateInvalid),
                    child: FormTextInput(
                      controller: _plate,
                      hint: l10n.plateNumberHint,
                      hasError: errors && state.isPlateInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarPlateNumberChanged(value)),
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.chassisNumberLabel,
                    isRequired: true,
                    error: errors && state.isChassisInvalid
                        ? l10n.chassisInvalidError
                        : null,
                    child: TextField(
                      controller: _chassis,
                      onChanged: (value) =>
                          bloc.add(AddCarChassisNumberChanged(value)),
                      textCapitalization: TextCapitalization.characters,
                      maxLength: AddCarState.vinLength,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(
                          RegExp('[A-Za-z0-9]'),
                        ),
                      ],
                      style: formInputTextStyle,
                      decoration: formInputDecoration(
                        hint: l10n.chassisNumberHint,
                        hasError: errors && state.isChassisInvalid,
                      ).copyWith(counterText: ''),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            CollapsibleSection(
              title: l10n.registrationCardSection,
              isRequired: true,
              hasError: errors &&
                  (state.isRegistrationExpiryInvalid ||
                      state.isRegistrationFrontInvalid ||
                      state.isRegistrationBackInvalid),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  LabeledField(
                    label: l10n.registrationExpiryLabel,
                    isRequired: true,
                    error: required(invalid: state.isRegistrationExpiryInvalid),
                    child: FormDateField(
                      value: state.registrationExpiry,
                      hint: l10n.dateHint,
                      hasError: errors && state.isRegistrationExpiryInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarRegistrationExpiryChanged(value)),
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.registrationFrontLabel,
                    isRequired: true,
                    error: missingFile(
                      invalid: state.isRegistrationFrontInvalid,
                    ),
                    child: upload(
                      CarDocumentSlot.registrationFront,
                      l10n.uploadFrontHint,
                      state.isRegistrationFrontInvalid,
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.registrationBackLabel,
                    isRequired: true,
                    error:
                        missingFile(invalid: state.isRegistrationBackInvalid),
                    child: upload(
                      CarDocumentSlot.registrationBack,
                      l10n.uploadBackHint,
                      state.isRegistrationBackInvalid,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            CollapsibleSection(
              title: l10n.insuranceSection,
              isRequired: true,
              hasError: errors &&
                  (state.isInsuranceTypeInvalid ||
                      state.isInsuranceCompanyInvalid ||
                      state.isInsuranceExpiryInvalid ||
                      state.isInsurancePolicyInvalid),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  LabeledField(
                    label: l10n.insuranceTypeLabel,
                    isRequired: true,
                    error: required(invalid: state.isInsuranceTypeInvalid),
                    child: FormSelectField<CatalogItem>(
                      options: CarCatalog.insuranceTypes,
                      labelOf: (i) => i.label(language),
                      value: CatalogItem.byId(
                        CarCatalog.insuranceTypes,
                        state.insuranceTypeId,
                      ),
                      hint: l10n.selectHint,
                      sheetTitle: l10n.insuranceTypeLabel,
                      hasError: errors && state.isInsuranceTypeInvalid,
                      onChanged: (i) =>
                          bloc.add(AddCarInsuranceTypeChanged(i.id)),
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.insuranceCompanyLabel,
                    isRequired: true,
                    error: required(invalid: state.isInsuranceCompanyInvalid),
                    child: FormTextInput(
                      controller: _insurer,
                      hint: l10n.insuranceCompanyHint,
                      hasError: errors && state.isInsuranceCompanyInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarInsuranceCompanyChanged(value)),
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.insuranceExpiryLabel,
                    isRequired: true,
                    error: required(invalid: state.isInsuranceExpiryInvalid),
                    child: FormDateField(
                      value: state.insuranceExpiry,
                      hint: l10n.dateHint,
                      hasError: errors && state.isInsuranceExpiryInvalid,
                      onChanged: (value) =>
                          bloc.add(AddCarInsuranceExpiryChanged(value)),
                    ),
                  ),
                  gap,
                  LabeledField(
                    label: l10n.insurancePolicyLabel,
                    isRequired: true,
                    error: missingFile(invalid: state.isInsurancePolicyInvalid),
                    child: upload(
                      CarDocumentSlot.insurancePolicy,
                      l10n.uploadPolicyHint,
                      state.isInsurancePolicyInvalid,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
