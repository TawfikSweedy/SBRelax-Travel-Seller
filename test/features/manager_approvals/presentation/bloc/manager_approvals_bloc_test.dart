import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/usecases/get_pending_approvals_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_state.dart';

class _MockGetApprovals extends Mock implements GetPendingApprovalsUseCase {}

ApprovalApplicationEntity _app(String id, ApprovalKind kind) =>
    ApprovalApplicationEntity(
      id: id,
      kind: kind,
      applicantName: id,
      email: '$id@mail.com',
      phone: '1',
      targetCountry: 'Oman',
      status: ApprovalStatus.submitted,
      submittedAt: DateTime(2026, 11, 22),
    );

void main() {
  late _MockGetApprovals getApprovals;

  final overview = ApprovalsOverviewEntity(
    pendingEVisas: 10,
    pendingCompanySetups: 82,
    applications: <ApprovalApplicationEntity>[
      _app('visa', ApprovalKind.eVisa),
      _app('company', ApprovalKind.businessSetup),
    ],
  );

  setUp(() => getApprovals = _MockGetApprovals());

  ManagerApprovalsBloc build() =>
      ManagerApprovalsBloc(getApprovals: getApprovals);

  test('total pending adds both counts', () {
    expect(overview.totalPending, 92);
  });

  blocTest<ManagerApprovalsBloc, ManagerApprovalsState>(
    'load emits loading then loaded',
    setUp: () =>
        when(() => getApprovals()).thenAnswer((_) async => Success(overview)),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerApprovals()),
    expect: () => <ManagerApprovalsState>[
      const ManagerApprovalsState(status: ManagerApprovalsStatus.loading),
      ManagerApprovalsState(
        status: ManagerApprovalsStatus.loaded,
        overview: overview,
      ),
    ],
  );

  blocTest<ManagerApprovalsBloc, ManagerApprovalsState>(
    'load reports a failure',
    setUp: () => when(() => getApprovals()).thenAnswer(
      (_) async => const Error(ServerFailure(message: 'boom')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerApprovals()),
    expect: () => const <ManagerApprovalsState>[
      ManagerApprovalsState(status: ManagerApprovalsStatus.loading),
      ManagerApprovalsState(
        status: ManagerApprovalsStatus.failure,
        errorMessage: 'boom',
      ),
    ],
  );

  blocTest<ManagerApprovalsBloc, ManagerApprovalsState>(
    'filter narrows the list and All brings everything back',
    build: build,
    seed: () => ManagerApprovalsState(
      status: ManagerApprovalsStatus.loaded,
      overview: overview,
    ),
    act: (bloc) => bloc
      ..add(const ApprovalsFilterChanged(ApprovalKind.businessSetup))
      ..add(const ApprovalsFilterChanged(null)),
    verify: (bloc) => expect(bloc.state.visibleApplications.length, 2),
    expect: () => <Matcher>[
      isA<ManagerApprovalsState>().having(
        (s) => s.visibleApplications.map((a) => a.id),
        'visible',
        <String>['company'],
      ),
      isA<ManagerApprovalsState>().having((s) => s.filter, 'filter', isNull),
    ],
  );
}
