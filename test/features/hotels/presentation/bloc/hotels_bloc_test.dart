import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/delete_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/get_hotels_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/restore_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/save_room_inventory_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_state.dart';

class MockGetHotelsUseCase extends Mock implements GetHotelsUseCase {}

class MockRestoreHotelUseCase extends Mock implements RestoreHotelUseCase {}

class MockDeleteHotelUseCase extends Mock implements DeleteHotelUseCase {}

class MockSaveRoomInventoryUseCase extends Mock
    implements SaveRoomInventoryUseCase {}

HotelEntity _hotel({
  required String id,
  required String name,
  HotelStatus status = HotelStatus.approved,
  List<RoomInventoryItemEntity> rooms = const <RoomInventoryItemEntity>[],
}) =>
    HotelEntity(
      id: id,
      name: name,
      location: 'Amman · Jordan',
      referenceCode: 'SBH-$id',
      status: status,
      imagePath: '',
      viewsCount: 0,
      messagesCount: 0,
      rating: 0,
      priceUsd: 100,
      address: '',
      description: '',
      facilities: const <String>[],
      rooms: rooms,
    );

void main() {
  late MockGetHotelsUseCase getHotels;
  late MockRestoreHotelUseCase restoreHotel;
  late MockDeleteHotelUseCase deleteHotel;
  late MockSaveRoomInventoryUseCase saveInventory;

  const room = RoomInventoryItemEntity(
    id: 'r1',
    roomTypeName: 'King',
    bookedTonight: 3,
    availableRooms: 4,
  );
  final amman = _hotel(
    id: '1',
    name: 'Intercontinental Amman',
    rooms: const <RoomInventoryItemEntity>[room],
  );
  final lagoon = _hotel(
    id: '2',
    name: 'Blue Lagoon',
    status: HotelStatus.archived,
  );
  final hotels = <HotelEntity>[amman, lagoon];
  final loaded = HotelsState(status: HotelsStatus.loaded, hotels: hotels);

  HotelsBloc buildBloc() => HotelsBloc(
        getHotelsUseCase: getHotels,
        restoreHotelUseCase: restoreHotel,
        deleteHotelUseCase: deleteHotel,
        saveRoomInventoryUseCase: saveInventory,
      );

  setUpAll(() => registerFallbackValue(<HotelEntity>[]));

  setUp(() {
    getHotels = MockGetHotelsUseCase();
    restoreHotel = MockRestoreHotelUseCase();
    deleteHotel = MockDeleteHotelUseCase();
    saveInventory = MockSaveRoomInventoryUseCase();
  });

  group('HotelsBloc', () {
    blocTest<HotelsBloc, HotelsState>(
      'loads hotels',
      setUp: () => when(() => getHotels())
          .thenAnswer((_) async => Success<List<HotelEntity>>(hotels)),
      build: buildBloc,
      act: (bloc) => bloc.add(const LoadHotels()),
      expect: () => <HotelsState>[
        const HotelsState(status: HotelsStatus.loading),
        loaded,
      ],
    );

    blocTest<HotelsBloc, HotelsState>(
      'shows a failure when the first load fails',
      setUp: () => when(() => getHotels()).thenAnswer(
        (_) async => const Error<List<HotelEntity>>(
          NetworkFailure(message: 'offline'),
        ),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const LoadHotels()),
      expect: () => <HotelsState>[
        const HotelsState(status: HotelsStatus.loading),
        const HotelsState(
          status: HotelsStatus.failure,
          errorMessage: 'offline',
        ),
      ],
    );

    test('filters by status and search query', () {
      final state = loaded.copyWith(searchQuery: 'lagoon');
      expect(state.filteredHotels, <HotelEntity>[lagoon]);
      expect(
        loaded
            .copyWith(statusFilter: () => HotelStatus.approved)
            .filteredHotels,
        <HotelEntity>[amman],
      );
      expect(loaded.countFor(HotelStatus.archived), 1);
      expect(loaded.countFor(null), 2);
    });

    blocTest<HotelsBloc, HotelsState>(
      'never lowers a room below what is booked tonight',
      build: buildBloc,
      seed: () => loaded,
      act: (bloc) => bloc
        ..add(
          const RoomInventoryChanged(hotelId: '1', roomId: 'r1', delta: -1),
        )
        ..add(
          const RoomInventoryChanged(hotelId: '1', roomId: 'r1', delta: -1),
        ),
      expect: () => <HotelsState>[
        loaded.copyWith(roomDrafts: <String, int>{'1/r1': 3}),
      ],
    );

    blocTest<HotelsBloc, HotelsState>(
      'drops the draft when the count returns to the saved value',
      build: buildBloc,
      seed: () => loaded,
      act: (bloc) => bloc
        ..add(const RoomInventoryChanged(hotelId: '1', roomId: 'r1', delta: 1))
        ..add(
          const RoomInventoryChanged(hotelId: '1', roomId: 'r1', delta: -1),
        ),
      expect: () => <HotelsState>[
        loaded.copyWith(roomDrafts: <String, int>{'1/r1': 5}),
        loaded,
      ],
    );

    blocTest<HotelsBloc, HotelsState>(
      'saves only changed hotels and clears drafts',
      setUp: () => when(() => saveInventory(any()))
          .thenAnswer((_) async => const Success<void>(null)),
      build: buildBloc,
      seed: () => loaded.copyWith(roomDrafts: <String, int>{'1/r1': 6}),
      act: (bloc) => bloc.add(const SaveInventoryRequested()),
      verify: (_) {
        final sent = verify(() => saveInventory(captureAny())).captured.single
            as List<HotelEntity>;
        expect(sent.map((h) => h.id), <String>['1']);
        expect(sent.single.rooms.single.availableRooms, 6);
      },
      expect: () {
        final saved = amman.copyWith(
          rooms: <RoomInventoryItemEntity>[room.copyWith(availableRooms: 6)],
        );
        return <HotelsState>[
          loaded.copyWith(
            roomDrafts: <String, int>{'1/r1': 6},
            isSavingInventory: true,
          ),
          loaded.copyWith(
            hotels: <HotelEntity>[saved, lagoon],
            feedback: HotelsFeedback.inventorySaved,
          ),
        ];
      },
    );

    blocTest<HotelsBloc, HotelsState>(
      'removes a deleted hotel',
      setUp: () => when(() => deleteHotel('2'))
          .thenAnswer((_) async => const Success<void>(null)),
      build: buildBloc,
      seed: () => loaded,
      act: (bloc) => bloc.add(const DeleteHotelRequested('2')),
      expect: () => <HotelsState>[
        loaded.copyWith(busyHotelIds: <String>{'2'}),
        loaded.copyWith(
          hotels: <HotelEntity>[amman],
          feedback: HotelsFeedback.hotelDeleted,
        ),
      ],
    );

    blocTest<HotelsBloc, HotelsState>(
      'reports a failed restore without changing hotels',
      setUp: () => when(() => restoreHotel('2')).thenAnswer(
        (_) async => const Error<void>(ServerFailure(message: 'nope')),
      ),
      build: buildBloc,
      seed: () => loaded,
      act: (bloc) => bloc.add(const RestoreHotelRequested('2')),
      expect: () => <HotelsState>[
        loaded.copyWith(busyHotelIds: <String>{'2'}),
        loaded.copyWith(actionError: 'nope'),
      ],
    );
  });
}
