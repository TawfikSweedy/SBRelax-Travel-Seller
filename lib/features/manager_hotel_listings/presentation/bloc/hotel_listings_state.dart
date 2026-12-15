import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

enum HotelListingsTab { agentAccounts, hotelListings }

enum HotelListingsLoadStatus { initial, loading, loaded, failure }

class HotelListingsState extends Equatable {
  const HotelListingsState({
    this.status = HotelListingsLoadStatus.initial,
    this.tab = HotelListingsTab.agentAccounts,
    this.agents,
    this.hotels,
    this.filter,
    this.errorMessage,
  });

  final HotelListingsLoadStatus status;
  final HotelListingsTab tab;
  final AgentAccountsOverviewEntity? agents;
  final HotelListingsOverviewEntity? hotels;
  final HotelListingStatus? filter;
  final String? errorMessage;

  bool get hasData => agents != null && hotels != null;

  List<HotelListingEntity> get visibleListings {
    final all = hotels?.listings ?? const <HotelListingEntity>[];
    final f = filter;
    return f == null ? all : all.where((l) => l.status == f).toList();
  }

  HotelListingsState copyWith({
    HotelListingsLoadStatus? status,
    HotelListingsTab? tab,
    AgentAccountsOverviewEntity? agents,
    HotelListingsOverviewEntity? hotels,
    HotelListingStatus? Function()? filter,
    String? errorMessage,
  }) =>
      HotelListingsState(
        status: status ?? this.status,
        tab: tab ?? this.tab,
        agents: agents ?? this.agents,
        hotels: hotels ?? this.hotels,
        filter: filter != null ? filter() : this.filter,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props =>
      <Object?>[status, tab, agents, hotels, filter, errorMessage];
}
