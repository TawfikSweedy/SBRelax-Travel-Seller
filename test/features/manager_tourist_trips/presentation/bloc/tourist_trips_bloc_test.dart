import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/usecases/tourist_trips_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';

class _GetPlaces extends Mock implements GetTouristPlacesUseCase {}

class _GetInquiries extends Mock implements GetTourInquiriesUseCase {}

class _SetActive extends Mock implements SetPlaceActiveUseCase {}

class _DeletePlace extends Mock implements DeletePlaceUseCase {}

class _UpdateStatus extends Mock implements UpdateInquiryStatusUseCase {}

class _DeleteInquiry extends Mock implements DeleteInquiryUseCase {}

TouristPlaceEntity _place(
  String id,
  String country,
  TouristPlaceCategory category, {
  bool isActive = true,
  bool isFeatured = false,
}) =>
    TouristPlaceEntity(
      id: id,
      name: 'Place $id',
      country: country,
      city: 'City',
      category: category,
      ticketPrice: 10,
      currency: 'USD',
      visitingHours: '08:00 AM - 05:00 PM',
      duration: '3 hours',
      isActive: isActive,
      isFeatured: isFeatured,
      imageUrl: '',
    );

TourInquiryEntity _inquiry(String id, TourInquiryStatus status) =>
    TourInquiryEntity(
      id: id,
      reference: 'TRIP-$id',
      source: 'WEB',
      status: status,
      customerName: 'Laura',
      customerPhone: '+44 1',
      customerEmail: 'l@mail.com',
      attractionName: 'Giza',
      country: 'Egypt',
      city: 'Giza',
      visitors: 2,
      addOns: const <TourAddOnEntity>[],
      totalAmount: 20,
      currency: 'USD',
    );

void main() {
  late _GetPlaces getPlaces;
  late _GetInquiries getInquiries;
  late _SetActive setActive;
  late _DeletePlace deletePlace;
  late _UpdateStatus updateStatus;
  late _DeleteInquiry deleteInquiry;

  final giza = _place(
    'a',
    'Egypt',
    TouristPlaceCategory.historical,
    isFeatured: true,
  );
  final cappadocia = _place(
    'b',
    'Turkey',
    TouristPlaceCategory.nature,
    isActive: false,
  );
  final places = TouristPlacesOverviewEntity(
    places: <TouristPlaceEntity>[giza, cappadocia],
    countries: const <String>['Egypt', 'Turkey', 'Tanzania'],
  );
  final pending = _inquiry('1', TourInquiryStatus.pending);
  final done = _inquiry('2', TourInquiryStatus.completed);
  final loaded = TouristTripsState(
    status: TouristTripsLoadStatus.loaded,
    places: places,
    inquiries: <TourInquiryEntity>[pending, done],
  );

  setUp(() {
    getPlaces = _GetPlaces();
    getInquiries = _GetInquiries();
    setActive = _SetActive();
    deletePlace = _DeletePlace();
    updateStatus = _UpdateStatus();
    deleteInquiry = _DeleteInquiry();
  });

  TouristTripsBloc build() => TouristTripsBloc(
        getPlaces: getPlaces,
        getInquiries: getInquiries,
        setPlaceActive: setActive,
        deletePlace: deletePlace,
        updateInquiryStatus: updateStatus,
        deleteInquiry: deleteInquiry,
      );

  blocTest<TouristTripsBloc, TouristTripsState>(
    'loads places and inquiries together',
    setUp: () {
      when(() => getPlaces()).thenAnswer(
        (_) async => Success<TouristPlacesOverviewEntity>(places),
      );
      when(() => getInquiries()).thenAnswer(
        (_) async => Success<List<TourInquiryEntity>>(
          <TourInquiryEntity>[pending, done],
        ),
      );
    },
    build: build,
    act: (bloc) => bloc.add(const LoadTouristTrips()),
    expect: () => <TouristTripsState>[
      const TouristTripsState(status: TouristTripsLoadStatus.loading),
      loaded,
    ],
  );

  blocTest<TouristTripsBloc, TouristTripsState>(
    'either list failing fails the page',
    setUp: () {
      when(() => getPlaces()).thenAnswer(
        (_) async => Success<TouristPlacesOverviewEntity>(places),
      );
      when(() => getInquiries()).thenAnswer(
        (_) async => const Error<List<TourInquiryEntity>>(
          ServerFailure(message: 'Down'),
        ),
      );
    },
    build: build,
    act: (bloc) => bloc.add(const LoadTouristTrips()),
    skip: 1,
    expect: () => <TouristTripsState>[
      const TouristTripsState(
        status: TouristTripsLoadStatus.failure,
        errorMessage: 'Down',
      ),
    ],
  );

  test('country, category and status chips combine', () {
    expect(
      loaded.copyWith(country: () => 'Egypt').visiblePlaces,
      <TouristPlaceEntity>[giza],
    );
    expect(
      loaded
          .copyWith(category: () => TouristPlaceCategory.nature)
          .visiblePlaces,
      <TouristPlaceEntity>[cappadocia],
    );
    expect(
      loaded.copyWith(placeFilter: PlaceFilter.featured).visiblePlaces,
      <TouristPlaceEntity>[giza],
    );
    expect(
      loaded
          .copyWith(
            country: () => 'Egypt',
            placeFilter: PlaceFilter.inactive,
          )
          .visiblePlaces,
      isEmpty,
    );
    expect(
      loaded
          .copyWith(inquiryFilter: () => TourInquiryStatus.completed)
          .visibleInquiries,
      <TourInquiryEntity>[done],
    );
    expect(loaded.inquiriesWith(TourInquiryStatus.pending), 1);
  });

  blocTest<TouristTripsBloc, TouristTripsState>(
    'activating a place updates its card once saved',
    setUp: () => when(() => setActive('b', isActive: true))
        .thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const PlaceActiveToggled('b', isActive: true)),
    expect: () => <TouristTripsState>[
      loaded.copyWith(busyIds: <String>{'b'}),
      loaded.copyWith(
        places: places.copyWith(
          places: <TouristPlaceEntity>[
            giza,
            cappadocia.copyWith(isActive: true),
          ],
        ),
      ),
    ],
  );

  blocTest<TouristTripsBloc, TouristTripsState>(
    'a failed switch keeps the place as it was and reports why',
    setUp: () => when(() => setActive('a', isActive: false)).thenAnswer(
      (_) async => const Error<void>(NetworkFailure(message: 'Offline')),
    ),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const PlaceActiveToggled('a', isActive: false)),
    expect: () => <TouristTripsState>[
      loaded.copyWith(busyIds: <String>{'a'}),
      loaded.copyWith(actionError: () => 'Offline'),
    ],
  );

  blocTest<TouristTripsBloc, TouristTripsState>(
    'deleting a place removes it',
    setUp: () => when(() => deletePlace('a'))
        .thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const PlaceDeleteRequested('a')),
    skip: 1,
    expect: () => <TouristTripsState>[
      loaded.copyWith(
        places: places.copyWith(places: <TouristPlaceEntity>[cappadocia]),
      ),
    ],
  );

  blocTest<TouristTripsBloc, TouristTripsState>(
    'changing an inquiry status, then deleting it',
    setUp: () {
      when(() => updateStatus('1', TourInquiryStatus.confirmed))
          .thenAnswer((_) async => const Success<void>(null));
      when(() => deleteInquiry('2'))
          .thenAnswer((_) async => const Success<void>(null));
    },
    build: build,
    seed: () => loaded,
    act: (bloc) async {
      bloc.add(
        const InquiryStatusChangeRequested('1', TourInquiryStatus.confirmed),
      );
      await Future<void>.delayed(Duration.zero);
      bloc.add(const InquiryDeleteRequested('2'));
    },
    verify: (bloc) => expect(
      bloc.state.inquiries,
      <TourInquiryEntity>[
        pending.copyWith(status: TourInquiryStatus.confirmed),
      ],
    ),
  );
}
