import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/usecases/tourist_trips_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_state.dart';

class TourInquiryDetailsBloc
    extends Bloc<TourInquiryDetailsEvent, TourInquiryDetailsState> {
  TourInquiryDetailsBloc({required GetTourInquiryUseCase getDetails})
      : _getDetails = getDetails,
        super(const TourInquiryDetailsState()) {
    on<LoadTourInquiryDetails>(_onLoad, transformer: droppable());
  }

  final GetTourInquiryUseCase _getDetails;

  Future<void> _onLoad(
    LoadTourInquiryDetails event,
    Emitter<TourInquiryDetailsState> emit,
  ) async {
    emit(
      TourInquiryDetailsState(
        status: TourInquiryDetailsStatus.loading,
        details: state.details,
      ),
    );
    final result = await _getDetails(event.id);
    result.fold(
      (failure) => emit(
        TourInquiryDetailsState(
          status: TourInquiryDetailsStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (details) => emit(
        TourInquiryDetailsState(
          status: TourInquiryDetailsStatus.loaded,
          details: details,
        ),
      ),
    );
  }
}
