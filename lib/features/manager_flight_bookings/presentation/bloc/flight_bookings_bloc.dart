import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/usecases/flight_bookings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_state.dart';

class FlightBookingsBloc
    extends Bloc<FlightBookingsEvent, FlightBookingsState> {
  FlightBookingsBloc({required GetFlightBookingsUseCase getBookings})
      : _getBookings = getBookings,
        super(const FlightBookingsState()) {
    on<LoadFlightBookings>(_onLoad, transformer: droppable());
    on<RefreshFlightBookings>(_onRefresh, transformer: droppable());
    on<FlightBookingsFilterChanged>(_onFilterChanged);
  }

  final GetFlightBookingsUseCase _getBookings;

  Future<void> _onLoad(
    LoadFlightBookings event,
    Emitter<FlightBookingsState> emit,
  ) async {
    emit(state.copyWith(status: FlightBookingsLoadStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshFlightBookings event,
    Emitter<FlightBookingsState> emit,
  ) =>
      _fetch(emit);

  Future<void> _fetch(Emitter<FlightBookingsState> emit) async {
    final result = await _getBookings();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: FlightBookingsLoadStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (overview) => emit(
        state.copyWith(
          status: FlightBookingsLoadStatus.loaded,
          overview: overview,
          errorMessage: () => null,
        ),
      ),
    );
  }

  void _onFilterChanged(
    FlightBookingsFilterChanged event,
    Emitter<FlightBookingsState> emit,
  ) {
    emit(state.copyWith(filter: () => event.status));
  }
}
