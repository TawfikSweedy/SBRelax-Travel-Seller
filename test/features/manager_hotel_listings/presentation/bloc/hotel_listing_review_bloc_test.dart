import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';

class _MockGetListing extends Mock implements GetHotelListingUseCase {}

class _MockApplyDecision extends Mock implements ApplyHotelDecisionUseCase {}

void main() {
  late _MockGetListing getListing;
  late _MockApplyDecision applyDecision;

  HotelListingDetailsEntity details(HotelListingStatus status) =>
      HotelListingDetailsEntity(
        id: 'h-1',
        reference: 'SBH-1',
        name: 'Soneva Jani Resort',
        status: status,
        submittedAt: DateTime(2026, 12, 8),
        images: const <String>[],
        description: '',
        address: 'Muscat',
        country: 'Oman',
        totalRooms: 20,
        primaryRoomType: '1 King Bed',
        roomTypes: const <HotelRoomTypeEntity>[],
        featuredFacilities: const <String>[],
        facilities: const <String>[],
        owner: const HotelOwnerEntity(
          fullName: 'Yousef Hassan',
          nationality: 'Oman',
          email: 'y@h.ai',
          phone: '+968',
          accountName: 'Yousef Hassan',
          accountEmail: 'y@h.ai',
        ),
        proposedPrice: 320,
        currency: 'USD',
        adminNotes: 'old',
      );

  setUp(() {
    getListing = _MockGetListing();
    applyDecision = _MockApplyDecision();
  });

  HotelListingReviewBloc build() => HotelListingReviewBloc(
        getListing: getListing,
        applyDecision: applyDecision,
      );

  for (final (status, expected) in <(HotelListingStatus, HotelDecision?)>[
    (HotelListingStatus.newSubmission, null),
    (HotelListingStatus.archived, null),
    (HotelListingStatus.approved, HotelDecision.approvePublish),
    (HotelListingStatus.underReview, HotelDecision.putUnderReview),
    (HotelListingStatus.rejected, HotelDecision.reject),
  ]) {
    blocTest<HotelListingReviewBloc, HotelListingReviewState>(
      'a ${status.name} listing preselects $expected',
      setUp: () => when(() => getListing('h-1')).thenAnswer(
        (_) async => Success<HotelListingDetailsEntity>(details(status)),
      ),
      build: build,
      act: (bloc) => bloc.add(const LoadHotelListingReview('h-1')),
      skip: 1,
      expect: () => <HotelListingReviewState>[
        HotelListingReviewState(
          status: HotelReviewLoadStatus.loaded,
          details: details(status),
          selected: expected,
          notes: 'old',
        ),
      ],
    );
  }

  blocTest<HotelListingReviewBloc, HotelListingReviewState>(
    'a rejection may be sent without notes',
    setUp: () => when(
      () => applyDecision(id: 'h-1', decision: HotelDecision.reject, notes: ''),
    ).thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => HotelListingReviewState(
      status: HotelReviewLoadStatus.loaded,
      details: details(HotelListingStatus.newSubmission),
      selected: HotelDecision.reject,
    ),
    act: (bloc) => bloc.add(const HotelDecisionSubmitted()),
    expect: () => <Matcher>[
      isA<HotelListingReviewState>().having(
        (s) => s.submitStatus,
        'submit',
        ReviewSubmitStatus.submitting,
      ),
      isA<HotelListingReviewState>()
          .having((s) => s.submitStatus, 'submit', ReviewSubmitStatus.success),
    ],
  );
}
