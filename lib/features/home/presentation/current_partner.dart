import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';

/// The signed-in seller from the home overview, when it's loaded.
PartnerInfo? currentPartner(BuildContext context) {
  try {
    final state = context.read<HomeBloc>().state;
    if (state is! HomeLoaded) return null;
    final overview = state.overview;
    return PartnerInfo(
      name: overview.fullName,
      phone: overview.phone,
      email: overview.email,
    );
  } on ProviderNotFoundException {
    // Pages outside the main tabs don't have the home overview.
    return null;
  }
}
