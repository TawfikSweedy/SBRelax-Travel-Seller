import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/submit_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';

/// The Add / Edit Hotel wizard. Pass [hotel] to edit it.
class AddHotelBloc extends Bloc<AddHotelEvent, AddHotelState> {
  AddHotelBloc({
    required SubmitHotelUseCase submitHotelUseCase,
    HotelEntity? hotel,
  })  : _submitHotel = submitHotelUseCase,
        super(hotel == null ? const AddHotelState() : _fromHotel(hotel)) {
    on<AddHotelNameChanged>(
      (event, emit) => emit(state.copyWith(name: event.name)),
    );
    on<AddHotelDescriptionChanged>(
      (event, emit) => emit(state.copyWith(description: event.description)),
    );
    on<AddHotelPriceChanged>(
      (event, emit) =>
          emit(state.copyWith(price: () => _parseAmount(event.price))),
    );
    on<AddHotelLocationChanged>(
      (event, emit) => emit(
        state.copyWith(
          city: event.city,
          country: event.country,
          address: event.address,
        ),
      ),
    );
    on<AddHotelFacilityToggled>(_onFacilityToggled);
    on<AddHotelBeachfrontChanged>(
      (event, emit) => emit(
        state.copyWith(
          hasBeachfront: event.value,
          facilityIds: _withFacility(HotelFacilityIds.beachfront, event.value),
        ),
      ),
    );
    on<AddHotelPrivateBeachChanged>(
      (event, emit) => emit(
        state.copyWith(
          hasPrivateBeach: event.value,
          facilityIds:
              _withFacility(HotelFacilityIds.privateBeachArea, event.value),
        ),
      ),
    );
    on<AddHotelCapacityChanged>(_onCapacityChanged);
    on<AddHotelRoomTypeToggled>(_onRoomTypeToggled);
    on<AddHotelRoomPriceChanged>(
      (event, emit) => _updateRoom(
        emit,
        event.typeId,
        (r) => r.copyWith(pricePerNightUsd: _parseAmount(event.price) ?? 0),
      ),
    );
    on<AddHotelRoomCountChanged>(
      (event, emit) => _updateRoom(emit, event.typeId, (r) {
        final next = r.roomsCount + event.delta;
        return next < r.minRooms ? r : r.copyWith(roomsCount: next);
      }),
    );
    on<AddHotelRoomGuestsChanged>(
      (event, emit) => _updateRoom(emit, event.typeId, (r) {
        final next = r.maxGuests + event.delta;
        return next < 1 ? r : r.copyWith(maxGuests: next);
      }),
    );
    on<AddHotelPhotosAdded>(_onPhotosAdded);
    on<AddHotelPhotoRemoved>(
      (event, emit) => emit(
        state.copyWith(
          photos: state.photos.where((p) => p != event.photo).toList(),
        ),
      ),
    );
    on<AddHotelNextPressed>(_onNext, transformer: droppable());
    on<AddHotelBackPressed>(_onBack);
    on<AddHotelStartedOver>(
      (event, emit) => emit(AddHotelState(formVersion: state.formVersion + 1)),
    );
  }

  final SubmitHotelUseCase _submitHotel;

  static AddHotelState _fromHotel(HotelEntity hotel) {
    final parts = hotel.location.split('·').map((p) => p.trim()).toList();
    final facilities = hotel.facilities.toSet();
    final photoPaths = hotel.galleryImages.isNotEmpty
        ? hotel.galleryImages
        : [hotel.imagePath];

    return AddHotelState(
      hotelId: hotel.id,
      name: hotel.name,
      description: hotel.description,
      price: hotel.priceUsd,
      city: parts.first,
      country: parts.length > 1 ? parts.last : '',
      address: hotel.address,
      facilityIds: facilities,
      hasBeachfront: facilities.contains(HotelFacilityIds.beachfront),
      hasPrivateBeach: facilities.contains(HotelFacilityIds.privateBeachArea),
      capacity:
          hotel.capacity ?? (hotel.totalRooms > 0 ? hotel.totalRooms : 10),
      rooms: <HotelRoomDraft>[
        for (final room in hotel.rooms)
          HotelRoomDraft(
            typeId: HotelCatalog.roomTypeByName(room.roomTypeName)?.id ??
                room.roomTypeName,
            name: room.roomTypeName,
            pricePerNightUsd: room.pricePerNightUsd,
            roomsCount: room.availableRooms,
            maxGuests: room.maxGuests,
            existingId: room.id,
            bookedTonight: room.bookedTonight,
          ),
      ],
      photos: <ListingPhoto>[
        for (final path in photoPaths.where((p) => p.isNotEmpty))
          ListingPhoto(
            path: path,
            source: path.startsWith('http')
                ? ListingPhotoSource.network
                : ListingPhotoSource.asset,
          ),
      ],
    );
  }

  void _onFacilityToggled(
    AddHotelFacilityToggled event,
    Emitter<AddHotelState> emit,
  ) {
    final id = event.facilityId;
    final ids = {...state.facilityIds};
    if (!ids.remove(id)) ids.add(id);
    emit(
      state.copyWith(
        facilityIds: ids,
        // Keep the Yes / No questions in step with the list.
        hasBeachfront:
            id == HotelFacilityIds.beachfront ? ids.contains(id) : null,
        hasPrivateBeach:
            id == HotelFacilityIds.privateBeachArea ? ids.contains(id) : null,
      ),
    );
  }

  Set<String> _withFacility(String id, bool include) => include
      ? {...state.facilityIds, id}
      : ({...state.facilityIds}..remove(id));

  void _onCapacityChanged(
    AddHotelCapacityChanged event,
    Emitter<AddHotelState> emit,
  ) {
    final next = state.capacity + event.delta;
    if (next < 1) return;
    emit(state.copyWith(capacity: next));
  }

  /// A room type with bookings tonight can't be removed; the screen checks
  /// [HotelRoomDraft.bookedTonight] to tell the seller why.
  void _onRoomTypeToggled(
    AddHotelRoomTypeToggled event,
    Emitter<AddHotelState> emit,
  ) {
    final type = event.type;
    final existing = state.room(type.id);
    if (existing == null) {
      emit(
        state.copyWith(
          rooms: <HotelRoomDraft>[
            ...state.rooms,
            HotelRoomDraft(typeId: type.id, name: type.en),
          ],
        ),
      );
      return;
    }
    if (existing.bookedTonight > 0) return;
    emit(
      state.copyWith(
        rooms: state.rooms.where((r) => r.typeId != type.id).toList(),
      ),
    );
  }

  void _updateRoom(
    Emitter<AddHotelState> emit,
    String typeId,
    HotelRoomDraft Function(HotelRoomDraft room) update,
  ) {
    emit(
      state.copyWith(
        rooms:
            state.rooms.map((r) => r.typeId == typeId ? update(r) : r).toList(),
      ),
    );
  }

  void _onPhotosAdded(AddHotelPhotosAdded event, Emitter<AddHotelState> emit) {
    final known = state.photos.map((p) => p.path).toSet();
    final added = <ListingPhoto>[
      for (final path in event.paths)
        // `add` is false for paths already there (or picked twice).
        if (path.isNotEmpty && known.add(path))
          ListingPhoto(path: path, source: ListingPhotoSource.file),
    ];
    emit(state.copyWith(photos: <ListingPhoto>[...state.photos, ...added]));
  }

  Future<void> _onNext(
    AddHotelNextPressed event,
    Emitter<AddHotelState> emit,
  ) async {
    if (state.isSubmitting) return;
    if (!state.isStepValid(state.step)) {
      emit(state.copyWith(showErrors: true));
      return;
    }
    if (state.isLastStep) {
      await _submit(emit);
      return;
    }
    emit(
      state.copyWith(
        step: AddHotelStep.values[state.step.index + 1],
        showErrors: false,
      ),
    );
  }

  void _onBack(AddHotelBackPressed event, Emitter<AddHotelState> emit) {
    if (state.step.index == 0 || state.isSubmitting) return;
    emit(
      state.copyWith(
        step: AddHotelStep.values[state.step.index - 1],
        showErrors: false,
      ),
    );
  }

  Future<void> _submit(Emitter<AddHotelState> emit) async {
    emit(state.copyWith(submitStatus: AddHotelSubmitStatus.submitting));
    final result = await _submitHotel(state.toDraft());
    switch (result) {
      case Success<void>():
        emit(state.copyWith(submitStatus: AddHotelSubmitStatus.success));
      case Error<void>(:final failure):
        emit(
          state.copyWith(
            submitStatus: AddHotelSubmitStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  static num? _parseAmount(String value) =>
      num.tryParse(value.trim().replaceAll(',', '.'));
}
