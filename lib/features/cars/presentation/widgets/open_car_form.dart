import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/current_partner.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';

/// Opens the Add Car wizard, or the edit flow for [car].
///
/// Needs a [CarsBloc] above [context]; it is refreshed after a submit.
void openCarForm(
  BuildContext context, {
  CarEntity? car,
  PartnerInfo? partner,
}) {
  context.pushNamed(
    AppRouter.addCarRouteName,
    extra: AddCarPassArgs(
      carsBloc: context.read<CarsBloc>(),
      car: car,
      partner: partner ?? currentPartner(context),
    ),
  );
}
