import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/delete_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/get_hotels_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/restore_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/save_room_inventory_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_state.dart';

class HotelsBloc extends Bloc<HotelsEvent, HotelsState> {
  HotelsBloc({
    required GetHotelsUseCase getHotelsUseCase,
    required RestoreHotelUseCase restoreHotelUseCase,
    required DeleteHotelUseCase deleteHotelUseCase,
    required SaveRoomInventoryUseCase saveRoomInventoryUseCase,
  })  : _getHotels = getHotelsUseCase,
        _restoreHotel = restoreHotelUseCase,
        _deleteHotel = deleteHotelUseCase,
        _saveRoomInventory = saveRoomInventoryUseCase,
        super(const HotelsState()) {
    on<LoadHotels>(_onLoad, transformer: droppable());
    on<RefreshHotels>(_onRefresh, transformer: droppable());
    on<HotelsSearchChanged>(
      (event, emit) => emit(state.copyWith(searchQuery: event.query)),
    );
    on<HotelsStatusFilterChanged>(
      (event, emit) => emit(state.copyWith(statusFilter: () => event.status)),
    );
    on<RoomInventoryChanged>(_onRoomInventoryChanged);
    on<SaveInventoryRequested>(_onSaveInventory, transformer: droppable());
    on<RestoreHotelRequested>(_onRestore);
    on<DeleteHotelRequested>(_onDelete);
  }

  final GetHotelsUseCase _getHotels;
  final RestoreHotelUseCase _restoreHotel;
  final DeleteHotelUseCase _deleteHotel;
  final SaveRoomInventoryUseCase _saveRoomInventory;

  Future<void> _onLoad(LoadHotels event, Emitter<HotelsState> emit) async {
    emit(state.copyWith(status: HotelsStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshHotels event,
    Emitter<HotelsState> emit,
  ) =>
      _fetch(emit);

  Future<void> _fetch(Emitter<HotelsState> emit) async {
    final result = await _getHotels();
    switch (result) {
      case Success<List<HotelEntity>>(:final data):
        emit(
          state.copyWith(
            status: HotelsStatus.loaded,
            hotels: data,
            roomDrafts: const <String, int>{},
            errorMessage: () => null,
          ),
        );
      case Error<List<HotelEntity>>(:final failure):
        if (state.hotels.isEmpty) {
          emit(
            state.copyWith(
              status: HotelsStatus.failure,
              errorMessage: () => failure.message,
            ),
          );
        } else {
          // Keep showing the data we already have.
          emit(
            state.copyWith(
              status: HotelsStatus.loaded,
              actionError: failure.message,
            ),
          );
        }
    }
  }

  void _onRoomInventoryChanged(
    RoomInventoryChanged event,
    Emitter<HotelsState> emit,
  ) {
    final hotel = state.hotelById(event.hotelId);
    if (hotel == null) return;
    final room = hotel.rooms.where((r) => r.id == event.roomId).firstOrNull;
    if (room == null) return;

    final current = state.availableRooms(hotel.id, room);
    // Inventory can never go below what is already booked.
    final next = current + event.delta;
    if (next < room.bookedTonight || next < 0) return;

    final key = HotelsState.draftKey(hotel.id, room.id);
    final drafts = Map<String, int>.of(state.roomDrafts);
    if (next == room.availableRooms) {
      drafts.remove(key);
    } else {
      drafts[key] = next;
    }
    emit(state.copyWith(roomDrafts: drafts));
  }

  Future<void> _onSaveInventory(
    SaveInventoryRequested event,
    Emitter<HotelsState> emit,
  ) async {
    if (!state.hasInventoryChanges) return;
    final changed = state.changedInventoryHotels;

    emit(state.copyWith(isSavingInventory: true));
    final result = await _saveRoomInventory(changed);
    switch (result) {
      case Success<void>():
        final byId = <String, HotelEntity>{for (final h in changed) h.id: h};
        emit(
          state.copyWith(
            hotels: state.hotels.map((h) => byId[h.id] ?? h).toList(),
            roomDrafts: const <String, int>{},
            isSavingInventory: false,
            feedback: HotelsFeedback.inventorySaved,
          ),
        );
      case Error<void>(:final failure):
        emit(
          state.copyWith(
            isSavingInventory: false,
            actionError: failure.message,
          ),
        );
    }
  }

  Future<void> _onRestore(
    RestoreHotelRequested event,
    Emitter<HotelsState> emit,
  ) async {
    if (state.busyHotelIds.contains(event.hotelId)) return;
    emit(state.copyWith(busyHotelIds: {...state.busyHotelIds, event.hotelId}));

    final result = await _restoreHotel(event.hotelId);
    final busy = {...state.busyHotelIds}..remove(event.hotelId);
    switch (result) {
      case Success<void>():
        // Re-read so the restored hotel shows the status the server gave it.
        final refreshed = await _getHotels();
        final hotels = refreshed.fold(
          (_) => state.hotels
              .map(
                (h) => h.id == event.hotelId
                    ? h.copyWith(status: HotelStatus.underReview)
                    : h,
              )
              .toList(),
          (data) => data,
        );
        emit(
          state.copyWith(
            hotels: hotels,
            busyHotelIds: busy,
            feedback: HotelsFeedback.hotelRestored,
          ),
        );
      case Error<void>(:final failure):
        emit(
          state.copyWith(busyHotelIds: busy, actionError: failure.message),
        );
    }
  }

  Future<void> _onDelete(
    DeleteHotelRequested event,
    Emitter<HotelsState> emit,
  ) async {
    if (state.busyHotelIds.contains(event.hotelId)) return;
    emit(state.copyWith(busyHotelIds: {...state.busyHotelIds, event.hotelId}));

    final result = await _deleteHotel(event.hotelId);
    final busy = {...state.busyHotelIds}..remove(event.hotelId);
    switch (result) {
      case Success<void>():
        final prefix = '${event.hotelId}/';
        emit(
          state.copyWith(
            hotels: state.hotels.where((h) => h.id != event.hotelId).toList(),
            roomDrafts: Map<String, int>.of(state.roomDrafts)
              ..removeWhere((key, _) => key.startsWith(prefix)),
            busyHotelIds: busy,
            feedback: HotelsFeedback.hotelDeleted,
          ),
        );
      case Error<void>(:final failure):
        emit(
          state.copyWith(busyHotelIds: busy, actionError: failure.message),
        );
    }
  }
}
