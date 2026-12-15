import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_state.dart';

/// The "Hotel Listings" module: agent accounts and hotel applications tabs.
class HotelListingsBloc extends Bloc<HotelListingsEvent, HotelListingsState> {
  HotelListingsBloc({
    required GetAgentAccountsUseCase getAgentAccounts,
    required GetHotelListingsUseCase getHotelListings,
  })  : _getAgentAccounts = getAgentAccounts,
        _getHotelListings = getHotelListings,
        super(const HotelListingsState()) {
    on<LoadHotelListings>(_onLoad, transformer: droppable());
    on<RefreshHotelListings>(_onRefresh, transformer: droppable());
    on<HotelListingsTabChanged>(_onTabChanged);
    on<HotelListingsFilterChanged>(_onFilterChanged);
  }

  final GetAgentAccountsUseCase _getAgentAccounts;
  final GetHotelListingsUseCase _getHotelListings;

  Future<void> _onLoad(
    LoadHotelListings event,
    Emitter<HotelListingsState> emit,
  ) async {
    emit(state.copyWith(status: HotelListingsLoadStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshHotelListings event,
    Emitter<HotelListingsState> emit,
  ) async {
    if (!state.hasData) {
      emit(state.copyWith(status: HotelListingsLoadStatus.loading));
    }
    await _fetch(emit);
  }

  void _onTabChanged(
    HotelListingsTabChanged event,
    Emitter<HotelListingsState> emit,
  ) {
    emit(state.copyWith(tab: event.tab));
  }

  void _onFilterChanged(
    HotelListingsFilterChanged event,
    Emitter<HotelListingsState> emit,
  ) {
    emit(state.copyWith(filter: () => event.status));
  }

  Future<void> _fetch(Emitter<HotelListingsState> emit) async {
    final (agentsResult, hotelsResult) =
        await (_getAgentAccounts(), _getHotelListings()).wait;

    String? error;
    var next = state;
    agentsResult.fold(
      (failure) => error = failure.message,
      (agents) => next = next.copyWith(agents: agents),
    );
    hotelsResult.fold(
      (failure) => error ??= failure.message,
      (hotels) => next = next.copyWith(hotels: hotels),
    );

    emit(
      error == null
          ? next.copyWith(status: HotelListingsLoadStatus.loaded)
          : next.copyWith(
              status: HotelListingsLoadStatus.failure,
              errorMessage: error,
            ),
    );
  }
}
