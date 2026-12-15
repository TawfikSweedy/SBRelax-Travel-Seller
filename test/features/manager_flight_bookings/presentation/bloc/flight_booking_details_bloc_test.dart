import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/usecases/flight_bookings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_state.dart';

class _MockGetBooking extends Mock implements GetFlightBookingUseCase {}

class _FakeDetails extends Fake implements FlightBookingDetailsEntity {}

void main() {
  late _MockGetBooking getBooking;
  final details = _FakeDetails();

  setUp(() => getBooking = _MockGetBooking());

  FlightBookingDetailsBloc build() =>
      FlightBookingDetailsBloc(getBooking: getBooking);

  blocTest<FlightBookingDetailsBloc, FlightBookingDetailsState>(
    'loads the details',
    setUp: () => when(() => getBooking('fb-1')).thenAnswer(
      (_) async => Success<FlightBookingDetailsEntity>(details),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadFlightBookingDetails('fb-1')),
    expect: () => <FlightBookingDetailsState>[
      const FlightBookingDetailsState(status: FlightDetailsLoadStatus.loading),
      FlightBookingDetailsState(
        status: FlightDetailsLoadStatus.loaded,
        details: details,
      ),
    ],
  );

  blocTest<FlightBookingDetailsBloc, FlightBookingDetailsState>(
    'a failed load keeps the message',
    setUp: () => when(() => getBooking('fb-1')).thenAnswer(
      (_) async => const Error<FlightBookingDetailsEntity>(
        ServerFailure(message: 'boom'),
      ),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadFlightBookingDetails('fb-1')),
    skip: 1,
    expect: () => const <FlightBookingDetailsState>[
      FlightBookingDetailsState(
        status: FlightDetailsLoadStatus.failure,
        errorMessage: 'boom',
      ),
    ],
  );
}
