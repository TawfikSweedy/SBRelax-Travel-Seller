import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/usecases/flight_bookings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_state.dart';

class _MockGetBookings extends Mock implements GetFlightBookingsUseCase {}

FlightBookingEntity _booking(String pnr, FlightBookingStatus status) =>
    FlightBookingEntity(
      id: pnr,
      pnr: pnr,
      customerName: 'Ali',
      customerEmail: 'a@mail.com',
      flightNumber: 'ZZ-1',
      origin: 'AUH',
      destination: 'CAI',
      paymentStatus: 'PAID',
      totalAmount: 100,
      currency: 'USD',
      status: status,
    );

void main() {
  late _MockGetBookings getBookings;

  final confirmed = _booking('A', FlightBookingStatus.confirmed);
  final pending = _booking('B', FlightBookingStatus.pending);
  final overview = FlightBookingsOverviewEntity(
    totalBookings: 2,
    issuedTickets: 0,
    revenue: 100,
    revenueCurrency: 'USD',
    cancellations: 0,
    activeMarkups: 1,
    bookings: <FlightBookingEntity>[confirmed, pending],
  );

  setUp(() => getBookings = _MockGetBookings());

  FlightBookingsBloc build() => FlightBookingsBloc(getBookings: getBookings);

  blocTest<FlightBookingsBloc, FlightBookingsState>(
    'loads the log',
    setUp: () => when(() => getBookings()).thenAnswer(
      (_) async => Success<FlightBookingsOverviewEntity>(overview),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadFlightBookings()),
    expect: () => <FlightBookingsState>[
      const FlightBookingsState(status: FlightBookingsLoadStatus.loading),
      FlightBookingsState(
        status: FlightBookingsLoadStatus.loaded,
        overview: overview,
      ),
    ],
  );

  blocTest<FlightBookingsBloc, FlightBookingsState>(
    'a failed refresh keeps the current log',
    setUp: () => when(() => getBookings()).thenAnswer(
      (_) async => const Error<FlightBookingsOverviewEntity>(
        ServerFailure(message: 'boom'),
      ),
    ),
    build: build,
    seed: () => FlightBookingsState(
      status: FlightBookingsLoadStatus.loaded,
      overview: overview,
    ),
    act: (bloc) => bloc.add(const RefreshFlightBookings()),
    expect: () => <FlightBookingsState>[
      FlightBookingsState(
        status: FlightBookingsLoadStatus.failure,
        overview: overview,
        errorMessage: 'boom',
      ),
    ],
  );

  blocTest<FlightBookingsBloc, FlightBookingsState>(
    'the status chip filters the visible bookings',
    build: build,
    seed: () => FlightBookingsState(
      status: FlightBookingsLoadStatus.loaded,
      overview: overview,
    ),
    act: (bloc) => bloc
      ..add(const FlightBookingsFilterChanged(FlightBookingStatus.pending))
      ..add(const FlightBookingsFilterChanged(null)),
    verify: (bloc) => expect(bloc.state.visibleBookings, [confirmed, pending]),
    expect: () => <Matcher>[
      isA<FlightBookingsState>().having(
        (s) => s.visibleBookings,
        'visible',
        <FlightBookingEntity>[pending],
      ),
      isA<FlightBookingsState>().having((s) => s.filter, 'filter', isNull),
    ],
  );
}
