import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/usecases/flight_bookings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_state.dart';

class FlightBookingDetailsBloc
    extends Bloc<FlightBookingDetailsEvent, FlightBookingDetailsState> {
  FlightBookingDetailsBloc({required GetFlightBookingUseCase getBooking})
      : _getBooking = getBooking,
        super(const FlightBookingDetailsState()) {
    on<LoadFlightBookingDetails>(_onLoad, transformer: droppable());
  }

  final GetFlightBookingUseCase _getBooking;

  Future<void> _onLoad(
    LoadFlightBookingDetails event,
    Emitter<FlightBookingDetailsState> emit,
  ) async {
    emit(
      FlightBookingDetailsState(
        status: FlightDetailsLoadStatus.loading,
        details: state.details,
      ),
    );
    final result = await _getBooking(event.id);
    result.fold(
      (failure) => emit(
        FlightBookingDetailsState(
          status: FlightDetailsLoadStatus.failure,
          details: state.details,
          errorMessage: failure.message,
        ),
      ),
      (details) => emit(
        FlightBookingDetailsState(
          status: FlightDetailsLoadStatus.loaded,
          details: details,
        ),
      ),
    );
  }
}
