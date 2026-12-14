import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/location_map_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/location_sheet.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

class BasicInfoStep extends StatefulWidget {
  const BasicInfoStep({super.key, this.partner});

  final PartnerInfo? partner;

  @override
  State<BasicInfoStep> createState() => _BasicInfoStepState();
}

class _BasicInfoStepState extends State<BasicInfoStep> {
  late final AddHotelState _initial = context.read<AddHotelBloc>().state;
  late final TextEditingController _name =
      TextEditingController(text: _initial.name);
  late final TextEditingController _description =
      TextEditingController(text: _initial.description);
  late final TextEditingController _price = TextEditingController(
    text: _initial.price == null ? '' : formatListingPrice(_initial.price!),
  );

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _editLocation(AddHotelState state) async {
    final bloc = context.read<AddHotelBloc>();
    final result = await showLocationSheet(
      context,
      title: context.l10n.hotelLocationTitle,
      initial: ListingLocation(
        city: state.city,
        country: state.country,
        address: state.address,
      ),
    );
    if (result == null) return;
    bloc.add(
      AddHotelLocationChanged(
        city: result.city,
        country: result.country,
        address: result.address,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddHotelBloc>();
    final partner = widget.partner;

    return BlocBuilder<AddHotelBloc, AddHotelState>(
      builder: (context, state) {
        final errors = state.showErrors;
        final hasLocation = !state.isLocationInvalid;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (partner != null) ...<Widget>[
              PartnerCard(partner: partner),
              SizedBox(height: 16.h),
            ],
            LabeledField(
              label: l10n.hotelNameLabel,
              isRequired: true,
              error: errors && state.isNameInvalid ? l10n.requiredField : null,
              child: FormTextInput(
                controller: _name,
                hint: l10n.hotelNameHint,
                hasError: errors && state.isNameInvalid,
                onChanged: (value) => bloc.add(AddHotelNameChanged(value)),
              ),
            ),
            SizedBox(height: 16.h),
            LabeledField(
              label: l10n.descriptionTitle,
              isRequired: true,
              error: errors && state.isDescriptionInvalid
                  ? l10n.requiredField
                  : null,
              child: FormTextInput(
                controller: _description,
                hint: l10n.hotelDescriptionHint,
                minLines: 4,
                hasError: errors && state.isDescriptionInvalid,
                onChanged: (value) =>
                    bloc.add(AddHotelDescriptionChanged(value)),
              ),
            ),
            SizedBox(height: 16.h),
            LabeledField(
              label: l10n.dailyPriceLabel,
              isRequired: true,
              error: errors && state.isPriceInvalid
                  ? l10n.priceInvalidError
                  : null,
              child: PriceInput(
                controller: _price,
                hint: l10n.priceHint,
                hasError: errors && state.isPriceInvalid,
                onChanged: (value) => bloc.add(AddHotelPriceChanged(value)),
              ),
            ),
            SizedBox(height: 16.h),
            LabeledField(
              label: l10n.mapLocationLabel,
              isRequired: true,
              error: errors && state.isLocationInvalid
                  ? l10n.locationRequiredError
                  : null,
              child: LocationMapField(
                onTap: () => _editLocation(state),
                hint: l10n.setLocationHint,
                showHint: !errors,
                address: hasLocation
                    ? '${state.address}, ${state.city}, ${state.country}'
                    : null,
              ),
            ),
          ],
        );
      },
    );
  }
}
