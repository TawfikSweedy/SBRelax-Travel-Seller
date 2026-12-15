import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/widgets/target_country_sheet.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';

/// Name of the picked target country, or "All countries".
String targetCountryLabel(BuildContext context, TargetCountryState state) =>
    state.selected?.name ?? context.l10n.allCountries;

/// The light "All countries" pill on the Manager list pages.
class TargetCountryPill extends StatelessWidget {
  const TargetCountryPill({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TargetCountryBloc, TargetCountryState>(
      buildWhen: (previous, current) => previous.selected != current.selected,
      builder: (context, state) => CountryFilterPill(
        label: targetCountryLabel(context, state),
        onTap: () => openTargetCountrySheet(context),
      ),
    );
  }
}

/// Runs [onChanged] when another target country is applied, so the page
/// reloads its data for it.
class TargetCountryListener extends StatelessWidget {
  const TargetCountryListener({
    required this.onChanged,
    required this.child,
    super.key,
  });

  /// Gets a context below the page's own bloc provider.
  final ValueChanged<BuildContext> onChanged;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TargetCountryBloc, TargetCountryState>(
      listenWhen: (previous, current) =>
          previous.selectedCode != current.selectedCode,
      listener: (context, state) => onChanged(context),
      child: child,
    );
  }
}
