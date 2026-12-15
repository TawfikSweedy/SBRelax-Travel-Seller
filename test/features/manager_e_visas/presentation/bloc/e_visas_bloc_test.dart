import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/usecases/e_visa_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_state.dart';

class _MockGetApplications extends Mock
    implements GetEVisaApplicationsUseCase {}

ApprovalApplicationEntity _app(String id, ApprovalStatus status) =>
    ApprovalApplicationEntity(
      id: id,
      kind: ApprovalKind.eVisa,
      applicantName: id,
      email: '$id@mail.com',
      phone: '1',
      targetCountry: 'Oman',
      status: status,
      submittedAt: DateTime(2026, 11, 22),
    );

void main() {
  late _MockGetApplications getApplications;

  final overview = EVisasOverviewEntity(
    totalApplications: 2,
    underReview: 1,
    approved: 1,
    rejectedOrCancelled: 0,
    supportedCountries: 8,
    applications: <ApprovalApplicationEntity>[
      _app('a', ApprovalStatus.underReview),
      _app('b', ApprovalStatus.approved),
    ],
  );

  setUp(() => getApplications = _MockGetApplications());

  EVisasBloc build() => EVisasBloc(getApplications: getApplications);

  blocTest<EVisasBloc, EVisasState>(
    'load emits loading then loaded',
    setUp: () => when(() => getApplications())
        .thenAnswer((_) async => Success(overview)),
    build: build,
    act: (bloc) => bloc.add(const LoadEVisas()),
    expect: () => <EVisasState>[
      const EVisasState(status: EVisasStatus.loading),
      EVisasState(status: EVisasStatus.loaded, overview: overview),
    ],
  );

  blocTest<EVisasBloc, EVisasState>(
    'load failure keeps the message',
    setUp: () => when(() => getApplications()).thenAnswer(
      (_) async => const Error(ServerFailure(message: 'boom')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadEVisas()),
    expect: () => <EVisasState>[
      const EVisasState(status: EVisasStatus.loading),
      const EVisasState(status: EVisasStatus.failure, errorMessage: 'boom'),
    ],
  );

  blocTest<EVisasBloc, EVisasState>(
    'refresh keeps the list on screen',
    setUp: () => when(() => getApplications())
        .thenAnswer((_) async => Success(overview)),
    build: build,
    seed: () => EVisasState(status: EVisasStatus.loaded, overview: overview),
    act: (bloc) => bloc.add(const RefreshEVisas()),
    expect: () => <EVisasState>[],
    verify: (_) => verify(() => getApplications()).called(1),
  );

  test('status filter narrows the visible list and can be cleared', () {
    final state = EVisasState(status: EVisasStatus.loaded, overview: overview);
    final filtered = state.copyWith(filter: () => ApprovalStatus.approved);
    expect(filtered.visibleApplications.map((a) => a.id), <String>['b']);
    expect(
      filtered.copyWith(filter: () => null).visibleApplications,
      hasLength(2),
    );
  });
}
