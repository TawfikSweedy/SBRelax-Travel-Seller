import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/usecases/e_visa_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_state.dart';

class _MockGetApplication extends Mock implements GetEVisaApplicationUseCase {}

class _MockApplyDecision extends Mock implements ApplyEVisaDecisionUseCase {}

void main() {
  late _MockGetApplication getApplication;
  late _MockApplyDecision applyDecision;

  final details = EVisaApplicationDetailsEntity(
    id: 'ev-1',
    reference: 'AAF5A2EB',
    status: ApprovalStatus.submitted,
    passportCountry: 'Rwanda',
    fullName: 'Grace Uwase',
    passportNumber: 'PC1184229',
    issuingAuthority: 'Rwanda',
    dateOfBirth: DateTime(1994, 3, 14),
    dateOfExpiry: DateTime(2030, 3, 3),
    mrzLines: const <String>['P<RWA'],
    destination: 'Oman',
    travelDate: DateTime(2026, 12, 20),
    stayDays: 30,
    visitPurpose: 'Tourism',
    email: 'grace.u@mail.com',
    phone: '+250',
    documents: const <ApplicationDocumentEntity>[],
    reviewerNotes: 'old',
  );

  final loaded = EVisaReviewState(
    status: EVisaReviewStatus.loaded,
    details: details,
    selectedStatus: ApprovalStatus.submitted,
    notes: 'old',
  );

  setUp(() {
    getApplication = _MockGetApplication();
    applyDecision = _MockApplyDecision();
  });

  EVisaReviewBloc build() => EVisaReviewBloc(
        getApplication: getApplication,
        applyDecision: applyDecision,
      );

  blocTest<EVisaReviewBloc, EVisaReviewState>(
    'load preselects the current status and notes',
    setUp: () => when(() => getApplication('ev-1'))
        .thenAnswer((_) async => Success(details)),
    build: build,
    act: (bloc) => bloc.add(const LoadEVisaReview('ev-1')),
    expect: () => <EVisaReviewState>[
      const EVisaReviewState(status: EVisaReviewStatus.loading),
      loaded,
    ],
  );

  blocTest<EVisaReviewBloc, EVisaReviewState>(
    'submit sends the chosen status and trimmed notes',
    setUp: () => when(
      () => applyDecision(
        id: 'ev-1',
        status: ApprovalStatus.approved,
        notes: 'ok',
      ),
    ).thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc
      ..add(const ReviewStatusSelected(ApprovalStatus.approved))
      ..add(const ReviewNotesChanged('  ok '))
      ..add(const ReviewDecisionSubmitted()),
    expect: () => <EVisaReviewState>[
      loaded.copyWith(selectedStatus: ApprovalStatus.approved),
      loaded.copyWith(selectedStatus: ApprovalStatus.approved, notes: '  ok '),
      loaded.copyWith(
        selectedStatus: ApprovalStatus.approved,
        notes: '  ok ',
        decisionStatus: DecisionStatus.submitting,
      ),
      loaded.copyWith(
        selectedStatus: ApprovalStatus.approved,
        notes: '  ok ',
        decisionStatus: DecisionStatus.success,
      ),
    ],
  );

  blocTest<EVisaReviewBloc, EVisaReviewState>(
    'submit failure reports the message',
    setUp: () => when(
      () => applyDecision(
        id: any(named: 'id'),
        status: ApprovalStatus.submitted,
        notes: any(named: 'notes'),
      ),
    ).thenAnswer((_) async => const Error(NetworkFailure(message: 'offline'))),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const ReviewDecisionSubmitted()),
    expect: () => <EVisaReviewState>[
      loaded.copyWith(decisionStatus: DecisionStatus.submitting),
      loaded.copyWith(
        decisionStatus: DecisionStatus.failure,
        errorMessage: 'offline',
      ),
    ],
  );
}
