import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_state.dart';

class _MockGetAgents extends Mock implements GetAgentAccountsUseCase {}

class _MockGetHotels extends Mock implements GetHotelListingsUseCase {}

void main() {
  late _MockGetAgents getAgents;
  late _MockGetHotels getHotels;

  const agents = AgentAccountsOverviewEntity(
    newApplications: 0,
    approvedActive: 0,
    rejected: 0,
    total: 0,
    pendingAccounts: <AgentAccountEntity>[],
  );

  HotelListingEntity listing(String id, HotelListingStatus status) =>
      HotelListingEntity(
        id: id,
        name: id,
        imageUrl: '',
        roomsCount: 1,
        primaryRoomType: '',
        highlights: const <String>[],
        city: '',
        country: '',
        ownerName: '',
        ownerPhone: '',
        dailyPrice: 1,
        currency: 'USD',
        submittedAt: DateTime(2026),
        status: status,
      );

  final hotels = HotelListingsOverviewEntity(
    total: 2,
    newSubmissions: 1,
    underReview: 0,
    approved: 1,
    rejected: 0,
    listings: <HotelListingEntity>[
      listing('a', HotelListingStatus.newSubmission),
      listing('b', HotelListingStatus.approved),
    ],
  );

  setUp(() {
    getAgents = _MockGetAgents();
    getHotels = _MockGetHotels();
  });

  HotelListingsBloc build() => HotelListingsBloc(
        getAgentAccounts: getAgents,
        getHotelListings: getHotels,
      );

  blocTest<HotelListingsBloc, HotelListingsState>(
    'load fetches both tabs',
    setUp: () {
      when(() => getAgents()).thenAnswer(
        (_) async => const Success<AgentAccountsOverviewEntity>(agents),
      );
      when(() => getHotels()).thenAnswer(
        (_) async => Success<HotelListingsOverviewEntity>(hotels),
      );
    },
    build: build,
    act: (bloc) => bloc.add(const LoadHotelListings()),
    expect: () => <HotelListingsState>[
      const HotelListingsState(status: HotelListingsLoadStatus.loading),
      HotelListingsState(
        status: HotelListingsLoadStatus.loaded,
        agents: agents,
        hotels: hotels,
      ),
    ],
  );

  blocTest<HotelListingsBloc, HotelListingsState>(
    'a failed tab reports the error and keeps the other tab',
    setUp: () {
      when(() => getAgents()).thenAnswer(
        (_) async => const Error<AgentAccountsOverviewEntity>(
          NetworkFailure(message: 'Offline'),
        ),
      );
      when(() => getHotels()).thenAnswer(
        (_) async => Success<HotelListingsOverviewEntity>(hotels),
      );
    },
    build: build,
    act: (bloc) => bloc.add(const LoadHotelListings()),
    skip: 1,
    expect: () => <HotelListingsState>[
      HotelListingsState(
        status: HotelListingsLoadStatus.failure,
        hotels: hotels,
        errorMessage: 'Offline',
      ),
    ],
  );

  blocTest<HotelListingsBloc, HotelListingsState>(
    'tab and filter changes; the filter narrows the listings',
    build: build,
    seed: () => HotelListingsState(
      status: HotelListingsLoadStatus.loaded,
      agents: agents,
      hotels: hotels,
    ),
    act: (bloc) => bloc
      ..add(const HotelListingsTabChanged(HotelListingsTab.hotelListings))
      ..add(const HotelListingsFilterChanged(HotelListingStatus.approved))
      ..add(const HotelListingsFilterChanged(null)),
    expect: () => <Matcher>[
      isA<HotelListingsState>()
          .having((s) => s.tab, 'tab', HotelListingsTab.hotelListings),
      isA<HotelListingsState>().having(
        (s) => s.visibleListings.map((l) => l.id),
        'visible',
        <String>['b'],
      ),
      isA<HotelListingsState>()
          .having((s) => s.visibleListings.length, 'visible', 2),
    ],
  );
}
