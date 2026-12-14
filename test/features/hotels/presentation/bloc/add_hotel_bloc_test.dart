import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/submit_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';

class MockSubmitHotelUseCase extends Mock implements SubmitHotelUseCase {}

const _hotel = HotelEntity(
  id: '1',
  name: 'Intercontinental Amman',
  location: 'Amman · Jordan',
  referenceCode: 'SBH-1',
  status: HotelStatus.approved,
  imagePath: 'assets/images/a.jpg',
  viewsCount: 1,
  messagesCount: 0,
  rating: 4.8,
  priceUsd: 120,
  address: '5th Circle',
  description: 'Modern hotel',
  facilities: <String>['beachfront', 'free_wifi'],
  galleryImages: <String>['https://cdn/a.jpg', 'https://cdn/b.jpg'],
  capacity: 25,
  rooms: <RoomInventoryItemEntity>[
    RoomInventoryItemEntity(
      id: 'r1',
      roomTypeName: '1 King Bed',
      bookedTonight: 3,
      availableRooms: 10,
      pricePerNightUsd: 120,
    ),
  ],
);

final CatalogItem _king = HotelCatalog.roomType('king_bed')!;

void main() {
  late MockSubmitHotelUseCase submit;

  setUpAll(
    () => registerFallbackValue(
      const HotelDraft(
        name: '',
        description: '',
        priceUsd: 0,
        city: '',
        country: '',
        address: '',
        facilityIds: <String>{},
        capacity: 1,
        rooms: <HotelRoomDraft>[],
        photos: <ListingPhoto>[],
      ),
    ),
  );

  setUp(() => submit = MockSubmitHotelUseCase());

  AddHotelBloc addBloc() => AddHotelBloc(submitHotelUseCase: submit);

  AddHotelBloc editBloc() =>
      AddHotelBloc(submitHotelUseCase: submit, hotel: _hotel);

  /// Adds the events in order and waits until the bloc has handled them.
  Future<void> send(AddHotelBloc bloc, List<AddHotelEvent> events) async {
    events.forEach(bloc.add);
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }

  Future<void> next(AddHotelBloc bloc) =>
      send(bloc, const <AddHotelEvent>[AddHotelNextPressed()]);

  Future<void> fillBasicInfo(AddHotelBloc bloc) => send(bloc, const [
        AddHotelNameChanged('Blue Lagoon'),
        AddHotelDescriptionChanged('Quiet suites'),
        AddHotelPriceChanged('80.5'),
        AddHotelLocationChanged(
          city: 'Kigali',
          country: 'Rwanda',
          address: 'KN 5 Rd',
        ),
      ]);

  test('Next on an empty first step shows errors and stays', () async {
    final bloc = addBloc();
    await next(bloc);
    expect(bloc.state.step, AddHotelStep.basicInfo);
    expect(bloc.state.showErrors, isTrue);
    expect(bloc.state.isNameInvalid, isTrue);
    expect(bloc.state.isPriceInvalid, isTrue);
    expect(bloc.state.isLocationInvalid, isTrue);
  });

  test('a valid first step moves on and clears errors', () async {
    final bloc = addBloc();
    await next(bloc);
    await fillBasicInfo(bloc);
    await next(bloc);
    expect(bloc.state.step, AddHotelStep.hotelDetails);
    expect(bloc.state.showErrors, isFalse);
    expect(bloc.state.price, 80.5);
  });

  test('beach answers and the facility list stay in step', () async {
    final bloc = addBloc();
    await send(bloc, const [AddHotelBeachfrontChanged(value: true)]);
    expect(bloc.state.hasFacility(HotelFacilityIds.beachfront), isTrue);

    await send(bloc, const [
      AddHotelFacilityToggled(HotelFacilityIds.beachfront),
    ]);
    expect(bloc.state.hasBeachfront, isFalse);
    expect(bloc.state.hasFacility(HotelFacilityIds.beachfront), isFalse);
  });

  test('room step needs a priced room type within capacity', () async {
    final bloc = addBloc();
    expect(bloc.state.isStepValid(AddHotelStep.roomDetails), isFalse);

    await send(bloc, [AddHotelRoomTypeToggled(_king)]);
    expect(bloc.state.isStepValid(AddHotelStep.roomDetails), isFalse);

    await send(bloc, const [AddHotelRoomPriceChanged('king_bed', '99')]);
    expect(bloc.state.isStepValid(AddHotelStep.roomDetails), isTrue);

    await send(bloc, [
      for (var i = 0; i < 10; i++)
        const AddHotelRoomCountChanged('king_bed', 1),
    ]);
    expect(bloc.state.roomsTotal, 11);
    expect(bloc.state.roomsExceedCapacity, isTrue);
  });

  test('photos step needs at least five photos', () async {
    final bloc = addBloc();
    await send(bloc, const [
      AddHotelPhotosAdded(<String>['/a', '/b', '/a']),
    ]);
    expect(bloc.state.photos.length, 2);
    expect(bloc.state.isStepValid(AddHotelStep.photos), isFalse);

    await send(bloc, const [
      AddHotelPhotosAdded(<String>['/c', '/d', '/e']),
    ]);
    expect(bloc.state.isStepValid(AddHotelStep.photos), isTrue);

    await send(bloc, [AddHotelPhotoRemoved(bloc.state.photos.first)]);
    expect(bloc.state.isStepValid(AddHotelStep.photos), isFalse);
  });

  test('editing prefills the form from the hotel', () {
    final state = editBloc().state;
    expect(state.isEditing, isTrue);
    expect(state.name, 'Intercontinental Amman');
    expect(state.city, 'Amman');
    expect(state.country, 'Jordan');
    expect(state.price, 120);
    expect(state.capacity, 25);
    expect(state.hasBeachfront, isTrue);
    expect(state.hasPrivateBeach, isFalse);
    expect(state.rooms.single.typeId, 'king_bed');
    expect(state.rooms.single.existingId, 'r1');
    expect(state.photos.first.source, ListingPhotoSource.network);
  });

  test('booked room types cannot be removed or go below bookings', () async {
    final bloc = editBloc();
    await send(bloc, [AddHotelRoomTypeToggled(_king)]);
    expect(bloc.state.rooms, hasLength(1));

    await send(bloc, [
      for (var i = 0; i < 20; i++)
        const AddHotelRoomCountChanged('king_bed', -1),
    ]);
    expect(bloc.state.rooms.single.roomsCount, 3);
  });

  test('submitting an edit sends the hotel id and reports success', () async {
    when(() => submit(any()))
        .thenAnswer((_) async => const Success<void>(null));
    final bloc = editBloc();
    await send(bloc, const [
      AddHotelPhotosAdded(<String>['/c', '/d', '/e']),
    ]);
    for (var i = 0; i < 3; i++) {
      await next(bloc);
    }
    expect(bloc.state.step, AddHotelStep.photos);

    await next(bloc);
    expect(bloc.state.submitStatus, AddHotelSubmitStatus.success);
    final draft =
        verify(() => submit(captureAny())).captured.single as HotelDraft;
    expect(draft.hotelId, '1');
    expect(draft.location, 'Amman · Jordan');
    expect(draft.photos.where((p) => p.isNew), hasLength(3));
  });

  test('a failed submit keeps the form and reports the error', () async {
    when(() => submit(any())).thenAnswer(
      (_) async => const Error<void>(ServerFailure(message: 'denied')),
    );
    final bloc = editBloc();
    await send(bloc, const [
      AddHotelPhotosAdded(<String>['/c', '/d', '/e']),
    ]);
    for (var i = 0; i < 4; i++) {
      await next(bloc);
    }
    expect(bloc.state.submitStatus, AddHotelSubmitStatus.failure);
    expect(bloc.state.errorMessage, 'denied');
    expect(bloc.state.step, AddHotelStep.photos);
  });

  test('back walks the steps and stays on the first one', () async {
    final bloc = addBloc();
    await fillBasicInfo(bloc);
    await next(bloc);
    await send(bloc, const [AddHotelBackPressed()]);
    expect(bloc.state.step, AddHotelStep.basicInfo);
    await send(bloc, const [AddHotelBackPressed()]);
    expect(bloc.state.step, AddHotelStep.basicInfo);
  });

  test('starting over clears the form', () async {
    final bloc = addBloc();
    await fillBasicInfo(bloc);
    await send(bloc, const [AddHotelStartedOver()]);
    expect(bloc.state.name, isEmpty);
    expect(bloc.state.formVersion, 1);
  });
}
