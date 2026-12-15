import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/usecases/tourist_trips_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_state.dart';

class TouristPlaceDetailsBloc
    extends Bloc<TouristPlaceDetailsEvent, TouristPlaceDetailsState> {
  TouristPlaceDetailsBloc({required GetTouristPlaceUseCase getDetails})
      : _getDetails = getDetails,
        super(const TouristPlaceDetailsState()) {
    on<LoadTouristPlaceDetails>(_onLoad, transformer: droppable());
  }

  final GetTouristPlaceUseCase _getDetails;

  Future<void> _onLoad(
    LoadTouristPlaceDetails event,
    Emitter<TouristPlaceDetailsState> emit,
  ) async {
    emit(
      TouristPlaceDetailsState(
        status: TouristPlaceDetailsStatus.loading,
        details: state.details,
      ),
    );
    final result = await _getDetails(event.id);
    result.fold(
      (failure) => emit(
        TouristPlaceDetailsState(
          status: TouristPlaceDetailsStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (details) => emit(
        TouristPlaceDetailsState(
          status: TouristPlaceDetailsStatus.loaded,
          details: details,
        ),
      ),
    );
  }
}
