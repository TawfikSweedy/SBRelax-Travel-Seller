import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/current_partner.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';

/// Opens the Add Hotel wizard, or the edit flow for [hotel].
///
/// Needs a [HotelsBloc] above [context]; it is refreshed after a submit.
void openHotelForm(
  BuildContext context, {
  HotelEntity? hotel,
  PartnerInfo? partner,
}) {
  context.pushNamed(
    AppRouter.addHotelRouteName,
    extra: AddHotelPassArgs(
      hotelsBloc: context.read<HotelsBloc>(),
      hotel: hotel,
      partner: partner ?? currentPartner(context),
    ),
  );
}
