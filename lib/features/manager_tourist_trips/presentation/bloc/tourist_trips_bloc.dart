import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/usecases/tourist_trips_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';

class TouristTripsBloc extends Bloc<TouristTripsEvent, TouristTripsState> {
  TouristTripsBloc({
    required GetTouristPlacesUseCase getPlaces,
    required GetTourInquiriesUseCase getInquiries,
    required SetPlaceActiveUseCase setPlaceActive,
    required DeletePlaceUseCase deletePlace,
    required UpdateInquiryStatusUseCase updateInquiryStatus,
    required DeleteInquiryUseCase deleteInquiry,
  })  : _getPlaces = getPlaces,
        _getInquiries = getInquiries,
        _setPlaceActive = setPlaceActive,
        _deletePlace = deletePlace,
        _updateInquiryStatus = updateInquiryStatus,
        _deleteInquiry = deleteInquiry,
        super(const TouristTripsState()) {
    on<LoadTouristTrips>(_onLoad, transformer: droppable());
    on<RefreshTouristTrips>(_onRefresh, transformer: droppable());
    on<TouristTripsTabChanged>(
      (event, emit) => emit(state.copyWith(tab: event.tab)),
    );
    on<PlaceCountryChanged>(
      (event, emit) => emit(state.copyWith(country: () => event.country)),
    );
    on<PlaceCategoryChanged>(
      (event, emit) => emit(state.copyWith(category: () => event.category)),
    );
    on<PlaceFilterChanged>(
      (event, emit) => emit(state.copyWith(placeFilter: event.filter)),
    );
    on<InquiryFilterChanged>(
      (event, emit) => emit(state.copyWith(inquiryFilter: () => event.status)),
    );
    on<PlaceActiveToggled>(_onPlaceActiveToggled);
    on<PlaceDeleteRequested>(_onPlaceDelete);
    on<InquiryStatusChangeRequested>(_onInquiryStatus);
    on<InquiryDeleteRequested>(_onInquiryDelete);
  }

  final GetTouristPlacesUseCase _getPlaces;
  final GetTourInquiriesUseCase _getInquiries;
  final SetPlaceActiveUseCase _setPlaceActive;
  final DeletePlaceUseCase _deletePlace;
  final UpdateInquiryStatusUseCase _updateInquiryStatus;
  final DeleteInquiryUseCase _deleteInquiry;

  Future<void> _onLoad(
    LoadTouristTrips event,
    Emitter<TouristTripsState> emit,
  ) async {
    emit(state.copyWith(status: TouristTripsLoadStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshTouristTrips event,
    Emitter<TouristTripsState> emit,
  ) =>
      _fetch(emit);

  Future<void> _fetch(Emitter<TouristTripsState> emit) async {
    final (placesResult, inquiriesResult) =
        await (_getPlaces(), _getInquiries()).wait;
    final failure = placesResult.fold<Failure?>((f) => f, (_) => null) ??
        inquiriesResult.fold<Failure?>((f) => f, (_) => null);
    if (failure != null) {
      emit(
        state.copyWith(
          status: TouristTripsLoadStatus.failure,
          errorMessage: () => failure.message,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: TouristTripsLoadStatus.loaded,
        places: placesResult.fold((_) => null, (places) => places),
        inquiries: inquiriesResult.fold((_) => null, (list) => list),
        errorMessage: () => null,
      ),
    );
  }

  /// Marks [id] busy while [call] runs; on success applies [onSuccess].
  Future<void> _busy(
    String id,
    Emitter<TouristTripsState> emit,
    Future<Result<void>> Function() call,
    TouristTripsState Function(TouristTripsState state) onSuccess,
  ) async {
    if (state.busyIds.contains(id)) return;
    emit(
      state.copyWith(
        busyIds: <String>{...state.busyIds, id},
        actionError: () => null,
      ),
    );
    final result = await call();
    final busyIds = <String>{...state.busyIds}..remove(id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          busyIds: busyIds,
          actionError: () => failure.message,
        ),
      ),
      (_) => emit(onSuccess(state).copyWith(busyIds: busyIds)),
    );
  }

  TouristTripsState _withPlaces(
    TouristTripsState s,
    List<TouristPlaceEntity> Function(List<TouristPlaceEntity> places) update,
  ) {
    final places = s.places;
    return places == null
        ? s
        : s.copyWith(places: places.copyWith(places: update(places.places)));
  }

  TouristTripsState _withInquiries(
    TouristTripsState s,
    List<TourInquiryEntity> Function(List<TourInquiryEntity> list) update,
  ) =>
      s.copyWith(inquiries: update(s.inquiries ?? const <TourInquiryEntity>[]));

  Future<void> _onPlaceActiveToggled(
    PlaceActiveToggled event,
    Emitter<TouristTripsState> emit,
  ) =>
      _busy(
        event.placeId,
        emit,
        () => _setPlaceActive(event.placeId, isActive: event.isActive),
        (s) => _withPlaces(
          s,
          (places) => places
              .map(
                (p) => p.id == event.placeId
                    ? p.copyWith(isActive: event.isActive)
                    : p,
              )
              .toList(),
        ),
      );

  Future<void> _onPlaceDelete(
    PlaceDeleteRequested event,
    Emitter<TouristTripsState> emit,
  ) =>
      _busy(
        event.placeId,
        emit,
        () => _deletePlace(event.placeId),
        (s) => _withPlaces(
          s,
          (places) => places.where((p) => p.id != event.placeId).toList(),
        ),
      );

  Future<void> _onInquiryStatus(
    InquiryStatusChangeRequested event,
    Emitter<TouristTripsState> emit,
  ) =>
      _busy(
        event.inquiryId,
        emit,
        () => _updateInquiryStatus(event.inquiryId, event.status),
        (s) => _withInquiries(
          s,
          (list) => list
              .map(
                (i) => i.id == event.inquiryId
                    ? i.copyWith(status: event.status)
                    : i,
              )
              .toList(),
        ),
      );

  Future<void> _onInquiryDelete(
    InquiryDeleteRequested event,
    Emitter<TouristTripsState> emit,
  ) =>
      _busy(
        event.inquiryId,
        emit,
        () => _deleteInquiry(event.inquiryId),
        (s) => _withInquiries(
          s,
          (list) => list.where((i) => i.id != event.inquiryId).toList(),
        ),
      );
}
