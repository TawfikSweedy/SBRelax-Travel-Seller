import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

class ListingLocation {
  const ListingLocation({
    required this.city,
    required this.country,
    required this.address,
  });

  final String city;
  final String country;
  final String address;
}

/// City / country / address form. Returns null when dismissed.
Future<ListingLocation?> showLocationSheet(
  BuildContext context, {
  required ListingLocation initial,
  required String title,
}) {
  return showModalBottomSheet<ListingLocation>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    showDragHandle: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
    ),
    builder: (_) => _LocationSheet(initial: initial, title: title),
  );
}

class _LocationSheet extends StatefulWidget {
  const _LocationSheet({required this.initial, required this.title});

  final ListingLocation initial;
  final String title;

  @override
  State<_LocationSheet> createState() => _LocationSheetState();
}

class _LocationSheetState extends State<_LocationSheet> {
  late final TextEditingController _city =
      TextEditingController(text: widget.initial.city);
  late final TextEditingController _country =
      TextEditingController(text: widget.initial.country);
  late final TextEditingController _address =
      TextEditingController(text: widget.initial.address);
  bool _showErrors = false;

  @override
  void dispose() {
    _city.dispose();
    _country.dispose();
    _address.dispose();
    super.dispose();
  }

  void _save() {
    final fields = <String>[_city.text, _country.text, _address.text];
    if (fields.any((f) => f.trim().isEmpty)) {
      setState(() => _showErrors = true);
      return;
    }
    Navigator.of(context).pop(
      ListingLocation(
        city: _city.text.trim(),
        country: _country.text.trim(),
        address: _address.text.trim(),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label, String hint) {
    final missing = _showErrors && controller.text.trim().isEmpty;
    return LabeledField(
      label: label,
      isRequired: true,
      error: missing ? context.l10n.requiredField : null,
      child: FormTextInput(
        controller: controller,
        hint: hint,
        hasError: missing,
        onChanged: (_) {
          if (_showErrors) setState(() {});
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
              SizedBox(height: 16.h),
              _field(_city, l10n.cityLabel, l10n.cityHint),
              SizedBox(height: 12.h),
              _field(_country, l10n.countryLabel, l10n.countryHint),
              SizedBox(height: 12.h),
              _field(_address, l10n.fullAddressLabel, l10n.fullAddressHint),
              SizedBox(height: 24.h),
              NavyActionButton(label: l10n.saveButton, onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
