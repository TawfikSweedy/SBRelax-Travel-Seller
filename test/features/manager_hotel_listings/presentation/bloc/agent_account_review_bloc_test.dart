import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';

class _MockGetAccount extends Mock implements GetAgentAccountUseCase {}

class _MockApplyDecision extends Mock implements ApplyAgentDecisionUseCase {}

void main() {
  late _MockGetAccount getAccount;
  late _MockApplyDecision applyDecision;

  AgentAccountEntity account({
    bool emailVerified = true,
    AgentAccountStatus status = AgentAccountStatus.pendingReview,
  }) =>
      AgentAccountEntity(
        id: 'ag-1',
        name: 'Joseph Mrema',
        companyName: 'SAFARI LINE TOURS',
        email: 'info@safariline.co.tz',
        phone: '+255712000333',
        emailVerified: emailVerified,
        registeredAt: DateTime(2026, 12, 10, 19, 5),
        status: status,
      );

  setUpAll(() => registerFallbackValue(AgentDecision.approve));

  setUp(() {
    getAccount = _MockGetAccount();
    applyDecision = _MockApplyDecision();
  });

  AgentAccountReviewBloc build() => AgentAccountReviewBloc(
        getAccount: getAccount,
        applyDecision: applyDecision,
      );

  AgentAccountReviewState loaded(
    AgentAccountEntity a, {
    AgentDecision? selected,
    String notes = '',
  }) =>
      AgentAccountReviewState(
        status: AgentReviewLoadStatus.loaded,
        account: a,
        selected: selected,
        notes: notes,
      );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'a pending account loads with nothing selected',
    setUp: () => when(() => getAccount('ag-1'))
        .thenAnswer((_) async => Success<AgentAccountEntity>(account())),
    build: build,
    act: (bloc) => bloc.add(const LoadAgentAccountReview('ag-1')),
    expect: () => <AgentAccountReviewState>[
      const AgentAccountReviewState(status: AgentReviewLoadStatus.loading),
      loaded(account()),
    ],
  );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'a quick action preselects its decision; an active account preselects approve',
    setUp: () => when(() => getAccount('ag-1')).thenAnswer(
      (_) async => Success<AgentAccountEntity>(
        account(status: AgentAccountStatus.active),
      ),
    ),
    build: build,
    act: (bloc) async {
      bloc.add(
        const LoadAgentAccountReview(
          'ag-1',
          initialDecision: AgentDecision.reject,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      bloc.add(const LoadAgentAccountReview('ag-1'));
    },
    skip: 1,
    expect: () => <Matcher>[
      isA<AgentAccountReviewState>()
          .having((s) => s.selected, 'selected', AgentDecision.reject),
      isA<AgentAccountReviewState>()
          .having((s) => s.status, 'status', AgentReviewLoadStatus.loading),
      isA<AgentAccountReviewState>()
          .having((s) => s.selected, 'selected', AgentDecision.approve),
    ],
  );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'rejecting without a reason fails without calling the API',
    build: build,
    seed: () => loaded(account(), selected: AgentDecision.reject, notes: '  '),
    act: (bloc) => bloc.add(const AgentDecisionSubmitted()),
    expect: () => <AgentAccountReviewState>[
      loaded(account(), selected: AgentDecision.reject, notes: '  ').copyWith(
        submitStatus: ReviewSubmitStatus.failure,
        decisionError: () => AgentDecisionError.reasonRequired,
      ),
    ],
    verify: (_) => verifyNever(
      () => applyDecision(
        id: any(named: 'id'),
        decision: any(named: 'decision'),
        notes: any(named: 'notes'),
      ),
    ),
  );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'typing a reason clears the reason error',
    build: build,
    seed: () => loaded(account(), selected: AgentDecision.reject).copyWith(
      submitStatus: ReviewSubmitStatus.failure,
      decisionError: () => AgentDecisionError.reasonRequired,
    ),
    act: (bloc) => bloc.add(const AgentNotesChanged('Fake licence')),
    expect: () => <AgentAccountReviewState>[
      loaded(account(), selected: AgentDecision.reject, notes: 'Fake licence'),
    ],
  );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'approving an unverified email fails without calling the API',
    build: build,
    seed: () =>
        loaded(account(emailVerified: false), selected: AgentDecision.approve),
    act: (bloc) => bloc.add(const AgentDecisionSubmitted()),
    expect: () => <Matcher>[
      isA<AgentAccountReviewState>()
          .having((s) => s.submitStatus, 'submit', ReviewSubmitStatus.failure)
          .having(
            (s) => s.decisionError,
            'error',
            AgentDecisionError.emailNotVerified,
          ),
    ],
    verify: (_) => verifyNever(
      () => applyDecision(
        id: any(named: 'id'),
        decision: any(named: 'decision'),
        notes: any(named: 'notes'),
      ),
    ),
  );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'a valid rejection sends the trimmed reason',
    setUp: () => when(
      () => applyDecision(
        id: 'ag-1',
        decision: AgentDecision.reject,
        notes: 'Fake licence',
      ),
    ).thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded(
      account(),
      selected: AgentDecision.reject,
      notes: ' Fake licence ',
    ),
    act: (bloc) => bloc.add(const AgentDecisionSubmitted()),
    expect: () => <Matcher>[
      isA<AgentAccountReviewState>().having(
        (s) => s.submitStatus,
        'submit',
        ReviewSubmitStatus.submitting,
      ),
      isA<AgentAccountReviewState>()
          .having((s) => s.submitStatus, 'submit', ReviewSubmitStatus.success),
    ],
  );

  blocTest<AgentAccountReviewBloc, AgentAccountReviewState>(
    'an API failure keeps the error message',
    setUp: () => when(
      () => applyDecision(
        id: any(named: 'id'),
        decision: any(named: 'decision'),
        notes: any(named: 'notes'),
      ),
    ).thenAnswer(
      (_) async => const Error<void>(ServerFailure(message: 'Server down')),
    ),
    build: build,
    seed: () => loaded(account(), selected: AgentDecision.suspend),
    act: (bloc) => bloc.add(const AgentDecisionSubmitted()),
    skip: 1,
    expect: () => <Matcher>[
      isA<AgentAccountReviewState>()
          .having((s) => s.submitStatus, 'submit', ReviewSubmitStatus.failure)
          .having((s) => s.decisionError, 'error', isNull)
          .having((s) => s.errorMessage, 'message', 'Server down'),
    ],
  );
}
