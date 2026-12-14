import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/hotel_booking_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/usecases/get_requests_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/usecases/respond_to_request_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_event.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';

class MockGet extends Mock implements GetRequestsUseCase {}

class MockAccept extends Mock implements AcceptRequestUseCase {}

class MockReject extends Mock implements RejectRequestUseCase {}

const _guest = RequestCustomer(name: 'Ahmed Al-Harthy', phone: '+968 1');

HotelBookingRequest _hotel(
  String id,
  RequestStatus status, {
  int minutesAgo = 0,
  num total = 100,
  String name = 'Intercontinental Amman',
}) =>
    HotelBookingRequest(
      id: id,
      reference: 'BK-$id',
      status: status,
      customer: _guest,
      receivedAt: DateTime(2026, 12, 14, 12).subtract(
        Duration(minutes: minutesAgo),
      ),
      startDate: DateTime(2026, 12, 20),
      endDate: DateTime(2026, 12, 23),
      totalUsd: total,
      listingName: name,
      listingLocation: 'Amman · Jordan',
      roomType: '1 King Bed',
      pricePerNightUsd: 100,
    );

CarRentalRequest _car(String id, RequestStatus status, {num total = 90}) =>
    CarRentalRequest(
      id: id,
      reference: 'CR-$id',
      status: status,
      customer: const RequestCustomer(name: 'Lina Haddad', phone: '+962 1'),
      receivedAt: DateTime(2026, 12, 14),
      startDate: DateTime(2026, 12, 20, 10),
      endDate: DateTime(2026, 12, 22, 10),
      totalUsd: total,
      listingName: 'Hyundai Elantra 2022',
      listingLocation: 'Amman · Jordan',
      category: 'Sedan',
      specsSummary: 'Automatic',
      handover: CarHandover.airport,
      pickupLocation: 'Airport',
      pricePerDayUsd: 45,
    );

void main() {
  late MockGet get;
  late MockAccept accept;
  late MockReject reject;

  final hotels = <SellerRequest>[
    _hotel('1', RequestStatus.pending, minutesAgo: 10, total: 360),
    _hotel('2', RequestStatus.contacted, minutesAgo: 120, total: 1280),
    _hotel(
      '3',
      RequestStatus.confirmed,
      minutesAgo: 60,
      total: 240,
      name: 'Soneva Jani',
    ),
  ];
  final cars = <SellerRequest>[
    _car('1', RequestStatus.pending),
    _car('2', RequestStatus.confirmed, total: 190),
    _car('3', RequestStatus.completed, total: 300),
  ];

  setUpAll(() => registerFallbackValue(hotels.first));

  setUp(() {
    get = MockGet();
    accept = MockAccept();
    reject = MockReject();
    when(() => get(RequestKind.hotel))
        .thenAnswer((_) async => Success<List<SellerRequest>>(hotels));
    when(() => get(RequestKind.car))
        .thenAnswer((_) async => Success<List<SellerRequest>>(cars));
  });

  RequestsBloc build() => RequestsBloc(
        getRequestsUseCase: get,
        acceptRequestUseCase: accept,
        rejectRequestUseCase: reject,
      );

  blocTest<RequestsBloc, RequestsState>(
    'LoadRequests loads both tabs',
    build: build,
    act: (bloc) => bloc.add(const LoadRequests()),
    expect: () => <Matcher>[
      isA<RequestsState>()
          .having((s) => s.status, 'status', RequestsLoadStatus.loading),
      isA<RequestsState>()
          .having((s) => s.status, 'status', RequestsLoadStatus.loaded)
          .having((s) => s.hotelRequests, 'hotel', hotels)
          .having((s) => s.carRequests, 'car', cars),
    ],
  );

  blocTest<RequestsBloc, RequestsState>(
    'LoadRequests fails when a list fails',
    build: () {
      when(() => get(RequestKind.car)).thenAnswer(
        (_) async =>
            const Error<List<SellerRequest>>(ServerFailure(message: 'Down')),
      );
      return build();
    },
    act: (bloc) => bloc.add(const LoadRequests()),
    skip: 1,
    expect: () => <Matcher>[
      isA<RequestsState>()
          .having((s) => s.status, 'status', RequestsLoadStatus.failure)
          .having((s) => s.errorMessage, 'error', 'Down'),
    ],
  );

  blocTest<RequestsBloc, RequestsState>(
    'RefreshRequests keeps the lists and reports a failure',
    build: () {
      when(() => get(RequestKind.hotel)).thenAnswer(
        (_) async =>
            const Error<List<SellerRequest>>(NetworkFailure(message: 'Off')),
      );
      return build();
    },
    seed: () => RequestsState(
      status: RequestsLoadStatus.loaded,
      hotelRequests: hotels,
    ),
    act: (bloc) => bloc.add(const RefreshRequests()),
    expect: () => <Matcher>[
      isA<RequestsState>()
          .having((s) => s.status, 'status', RequestsLoadStatus.loaded)
          .having((s) => s.hotelRequests, 'hotel', hotels)
          .having((s) => s.actionError, 'error', 'Off'),
    ],
  );

  test('stats count by status and value sums confirmed + completed', () {
    final state = RequestsState(
      status: RequestsLoadStatus.loaded,
      hotelRequests: hotels,
      carRequests: cars,
    );
    expect(state.countFor(RequestKind.hotel, null), 3);
    expect(state.newCount(RequestKind.hotel), 1);
    expect(state.countFor(RequestKind.hotel, RequestStatus.contacted), 1);
    expect(state.bookedValue(RequestKind.car), 490);
  });

  test('visible applies tab filter, search and sort', () {
    final state = RequestsState(
      status: RequestsLoadStatus.loaded,
      hotelRequests: hotels,
    );
    expect(
      state.visible(RequestKind.hotel).map((r) => r.id),
      <String>['1', '3', '2'],
      reason: 'newest first',
    );
    expect(
      state
          .copyWith(sort: RequestsSort.highestTotal)
          .visible(RequestKind.hotel)
          .map((r) => r.id),
      <String>['2', '1', '3'],
    );
    expect(
      state.copyWith(searchQuery: 'soneva').visible(RequestKind.hotel),
      hasLength(1),
    );
    expect(
      state.copyWith(searchQuery: 'bk-2').visible(RequestKind.hotel).single.id,
      '2',
    );
    expect(
      state
          .copyWith(
            statusFilters: <RequestKind, RequestStatus?>{
              RequestKind.hotel: RequestStatus.confirmed,
            },
          )
          .visible(RequestKind.hotel)
          .single
          .id,
      '3',
    );
  });

  blocTest<RequestsBloc, RequestsState>(
    'the status filter belongs to the current tab',
    build: build,
    seed: () => RequestsState(
      status: RequestsLoadStatus.loaded,
      hotelRequests: hotels,
      carRequests: cars,
    ),
    act: (bloc) => bloc
      ..add(const RequestsStatusFilterChanged(RequestStatus.pending))
      ..add(const RequestsTabChanged(RequestKind.car)),
    verify: (bloc) {
      expect(bloc.state.tab, RequestKind.car);
      expect(bloc.state.filterOf(RequestKind.hotel), RequestStatus.pending);
      expect(bloc.state.filterOf(RequestKind.car), isNull);
    },
  );

  blocTest<RequestsBloc, RequestsState>(
    'accepting confirms the request and reports it',
    build: () {
      when(() => accept(any(), note: any(named: 'note')))
          .thenAnswer((_) async => const Success<void>(null));
      return build();
    },
    seed: () => RequestsState(
      status: RequestsLoadStatus.loaded,
      hotelRequests: hotels,
    ),
    act: (bloc) =>
        bloc.add(AcceptRequestSubmitted(hotels.first, note: 'Welcome')),
    expect: () => <Matcher>[
      isA<RequestsState>()
          .having((s) => s.busyKeys, 'busy', <String>{'hotel:1'}),
      isA<RequestsState>()
          .having((s) => s.busyKeys, 'busy', isEmpty)
          .having((s) => s.feedback, 'feedback', RequestsFeedback.accepted)
          .having(
            (s) => s.byId(RequestKind.hotel, '1')?.status,
            'status',
            RequestStatus.confirmed,
          ),
    ],
    verify: (_) =>
        verify(() => accept(hotels.first, note: 'Welcome')).called(1),
  );

  blocTest<RequestsBloc, RequestsState>(
    'a failed reject keeps the request and shows the error',
    build: () {
      when(
        () => reject(
          any(),
          reasonId: any(named: 'reasonId'),
          message: any(named: 'message'),
        ),
      ).thenAnswer(
        (_) async => const Error<void>(ServerFailure(message: 'Nope')),
      );
      return build();
    },
    seed: () => RequestsState(
      status: RequestsLoadStatus.loaded,
      carRequests: cars,
    ),
    act: (bloc) =>
        bloc.add(RejectRequestSubmitted(cars.first, reasonId: 'maintenance')),
    skip: 1,
    expect: () => <Matcher>[
      isA<RequestsState>().having((s) => s.actionError, 'error', 'Nope').having(
            (s) => s.byId(RequestKind.car, '1')?.status,
            'status',
            RequestStatus.pending,
          ),
    ],
  );

  test('duration counts nights / days, at least 1', () {
    expect(hotels.first.duration, 3);
    expect(cars.first.duration, 2);
    expect(_guest.initials, 'AA');
  });
}
