import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/usecases/business_setup_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_state.dart';

class _MockGetRequests extends Mock
    implements GetBusinessSetupRequestsUseCase {}

ApprovalApplicationEntity _request(String id, ApprovalStatus status) =>
    ApprovalApplicationEntity(
      id: id,
      kind: ApprovalKind.businessSetup,
      applicantName: id,
      email: '$id@mail.com',
      phone: '1',
      targetCountry: 'Oman',
      status: status,
      submittedAt: DateTime(2026, 11, 21),
    );

void main() {
  late _MockGetRequests getRequests;

  final overview = BusinessSetupOverviewEntity(
    totalRequests: 90,
    requests: <ApprovalApplicationEntity>[
      _request('a', ApprovalStatus.submitted),
      _request('b', ApprovalStatus.underReview),
    ],
  );

  setUp(() => getRequests = _MockGetRequests());

  BusinessSetupsBloc build() => BusinessSetupsBloc(getRequests: getRequests);

  blocTest<BusinessSetupsBloc, BusinessSetupsState>(
    'load emits loading then loaded',
    setUp: () =>
        when(() => getRequests()).thenAnswer((_) async => Success(overview)),
    build: build,
    act: (bloc) => bloc.add(const LoadBusinessSetups()),
    expect: () => <BusinessSetupsState>[
      const BusinessSetupsState(status: BusinessSetupsStatus.loading),
      BusinessSetupsState(
        status: BusinessSetupsStatus.loaded,
        overview: overview,
      ),
    ],
  );

  blocTest<BusinessSetupsBloc, BusinessSetupsState>(
    'load failure keeps the message',
    setUp: () => when(() => getRequests()).thenAnswer(
      (_) async => const Error(ServerFailure(message: 'boom')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadBusinessSetups()),
    expect: () => <BusinessSetupsState>[
      const BusinessSetupsState(status: BusinessSetupsStatus.loading),
      const BusinessSetupsState(
        status: BusinessSetupsStatus.failure,
        errorMessage: 'boom',
      ),
    ],
  );

  blocTest<BusinessSetupsBloc, BusinessSetupsState>(
    'status filter narrows the visible list',
    build: build,
    seed: () => BusinessSetupsState(
      status: BusinessSetupsStatus.loaded,
      overview: overview,
    ),
    act: (bloc) => bloc.add(
      const BusinessSetupsStatusFilterChanged(ApprovalStatus.underReview),
    ),
    verify: (bloc) => expect(
      bloc.state.visibleRequests.map((r) => r.id),
      <String>['b'],
    ),
  );
}
