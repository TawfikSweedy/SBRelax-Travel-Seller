import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_state.dart';

sealed class HotelListingsEvent extends Equatable {
  const HotelListingsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// Loads both tabs, showing a spinner.
final class LoadHotelListings extends HotelListingsEvent {
  const LoadHotelListings();
}

/// Reloads both tabs and keeps the current lists on screen.
final class RefreshHotelListings extends HotelListingsEvent {
  const RefreshHotelListings();
}

final class HotelListingsTabChanged extends HotelListingsEvent {
  const HotelListingsTabChanged(this.tab);

  final HotelListingsTab tab;

  @override
  List<Object?> get props => <Object?>[tab];
}

/// `null` shows every listing.
final class HotelListingsFilterChanged extends HotelListingsEvent {
  const HotelListingsFilterChanged(this.status);

  final HotelListingStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}
