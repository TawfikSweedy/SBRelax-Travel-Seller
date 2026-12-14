import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/delete_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/get_cars_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/restore_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_state.dart';

class CarsBloc extends Bloc<CarsEvent, CarsState> {
  CarsBloc({
    required GetCarsUseCase getCarsUseCase,
    required RestoreCarUseCase restoreCarUseCase,
    required DeleteCarUseCase deleteCarUseCase,
  })  : _getCars = getCarsUseCase,
        _restoreCar = restoreCarUseCase,
        _deleteCar = deleteCarUseCase,
        super(const CarsState()) {
    on<LoadCars>(_onLoad, transformer: droppable());
    on<RefreshCars>((event, emit) => _fetch(emit), transformer: droppable());
    on<CarsSearchChanged>(
      (event, emit) => emit(state.copyWith(searchQuery: event.query)),
    );
    on<CarsStatusFilterChanged>(
      (event, emit) => emit(state.copyWith(statusFilter: () => event.status)),
    );
    on<CarsAttributeFiltersChanged>(
      (event, emit) => emit(
        state.copyWith(
          transmissionFilter: () => event.transmission,
          fuelFilter: () => event.fuelType,
        ),
      ),
    );
    on<RestoreCarRequested>(_onRestore);
    on<DeleteCarRequested>(_onDelete);
  }

  final GetCarsUseCase _getCars;
  final RestoreCarUseCase _restoreCar;
  final DeleteCarUseCase _deleteCar;

  Future<void> _onLoad(LoadCars event, Emitter<CarsState> emit) async {
    emit(state.copyWith(status: CarsStatus.loading));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<CarsState> emit) async {
    final result = await _getCars();
    switch (result) {
      case Success<List<CarEntity>>(:final data):
        emit(
          state.copyWith(
            status: CarsStatus.loaded,
            cars: data,
            errorMessage: () => null,
          ),
        );
      case Error<List<CarEntity>>(:final failure):
        if (state.cars.isEmpty) {
          emit(
            state.copyWith(
              status: CarsStatus.failure,
              errorMessage: () => failure.message,
            ),
          );
        } else {
          // Keep showing the data we already have.
          emit(
            state.copyWith(
              status: CarsStatus.loaded,
              actionError: failure.message,
            ),
          );
        }
    }
  }

  Future<void> _onRestore(
    RestoreCarRequested event,
    Emitter<CarsState> emit,
  ) async {
    if (state.busyCarIds.contains(event.carId)) return;
    emit(state.copyWith(busyCarIds: {...state.busyCarIds, event.carId}));

    final result = await _restoreCar(event.carId);
    final busy = {...state.busyCarIds}..remove(event.carId);
    switch (result) {
      case Success<void>():
        // Re-read so the restored car shows the status the server gave it.
        final refreshed = await _getCars();
        final cars = refreshed.fold(
          (_) => state.cars
              .map(
                (c) => c.id == event.carId
                    ? c.copyWith(status: CarStatus.underReview)
                    : c,
              )
              .toList(),
          (data) => data,
        );
        emit(
          state.copyWith(
            cars: cars,
            busyCarIds: busy,
            feedback: CarsFeedback.carRestored,
          ),
        );
      case Error<void>(:final failure):
        emit(state.copyWith(busyCarIds: busy, actionError: failure.message));
    }
  }

  Future<void> _onDelete(
    DeleteCarRequested event,
    Emitter<CarsState> emit,
  ) async {
    if (state.busyCarIds.contains(event.carId)) return;
    emit(state.copyWith(busyCarIds: {...state.busyCarIds, event.carId}));

    final result = await _deleteCar(event.carId);
    final busy = {...state.busyCarIds}..remove(event.carId);
    switch (result) {
      case Success<void>():
        emit(
          state.copyWith(
            cars: state.cars.where((c) => c.id != event.carId).toList(),
            busyCarIds: busy,
            feedback: CarsFeedback.carDeleted,
          ),
        );
      case Error<void>(:final failure):
        emit(state.copyWith(busyCarIds: busy, actionError: failure.message));
    }
  }
}
