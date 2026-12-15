import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/usecases/car_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_state.dart';

class CarListingsBloc extends Bloc<CarListingsEvent, CarListingsState> {
  CarListingsBloc({required GetCarListingsUseCase getListings})
      : _getListings = getListings,
        super(const CarListingsState()) {
    on<LoadCarListings>(_onLoad, transformer: droppable());
    on<RefreshCarListings>(_onRefresh, transformer: droppable());
    on<CarListingsSearchChanged>(_onSearchChanged);
    on<CarListingsFilterChanged>(_onFilterChanged);
  }

  final GetCarListingsUseCase _getListings;

  Future<void> _onLoad(
    LoadCarListings event,
    Emitter<CarListingsState> emit,
  ) async {
    emit(state.copyWith(status: CarListingsLoadStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshCarListings event,
    Emitter<CarListingsState> emit,
  ) =>
      _fetch(emit);

  Future<void> _fetch(Emitter<CarListingsState> emit) async {
    final result = await _getListings();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CarListingsLoadStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (listings) => emit(
        state.copyWith(
          status: CarListingsLoadStatus.loaded,
          listings: listings,
          errorMessage: () => null,
        ),
      ),
    );
  }

  void _onSearchChanged(
    CarListingsSearchChanged event,
    Emitter<CarListingsState> emit,
  ) {
    emit(state.copyWith(query: event.query));
  }

  void _onFilterChanged(
    CarListingsFilterChanged event,
    Emitter<CarListingsState> emit,
  ) {
    emit(state.copyWith(filter: () => event.status));
  }
}
