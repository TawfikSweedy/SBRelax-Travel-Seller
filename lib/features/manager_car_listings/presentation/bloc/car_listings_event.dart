import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

sealed class CarListingsEvent extends Equatable {
  const CarListingsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadCarListings extends CarListingsEvent {
  const LoadCarListings();
}

/// Reloads without hiding the current list, e.g. after a decision.
final class RefreshCarListings extends CarListingsEvent {
  const RefreshCarListings();
}

final class CarListingsSearchChanged extends CarListingsEvent {
  const CarListingsSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

/// `null` shows every status.
final class CarListingsFilterChanged extends CarListingsEvent {
  const CarListingsFilterChanged(this.status);

  final CarListingStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}
