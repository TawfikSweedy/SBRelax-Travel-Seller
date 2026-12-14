import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/stat_tile.dart';

/// Total / Approved / Pending / Rejected tiles.
class FleetStatsRow extends StatelessWidget {
  const FleetStatsRow({required this.state, super.key});

  final CarsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tiles = <Widget>[
      StatTile(
        value: state.countFor(null).toString(),
        label: l10n.statTotal,
        color: AppColors.secondary,
      ),
      StatTile(
        value: state.countFor(CarStatus.approved).toString(),
        label: l10n.statusApproved,
        color: AppColors.success,
      ),
      StatTile(
        value: state.pendingCount.toString(),
        label: l10n.statPending,
        color: AppColors.pending,
      ),
      StatTile(
        value: state.countFor(CarStatus.rejected).toString(),
        label: l10n.statusRejected,
        color: AppColors.error,
      ),
    ];

    return StatTilesRow(tiles: tiles);
  }
}
