import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/usecases/roles_permissions_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_state.dart';

class _MockGetTeam extends Mock implements GetAdminTeamUseCase {}

const AdminAccountEntity _sara = AdminAccountEntity(
  id: 'a',
  fullName: 'Sara Khalil',
  jobTitle: 'General Manager',
  email: 'manager@sbrelaxtravel.com',
  role: AdminRole.superAdmin,
  isActive: true,
  isCurrentUser: true,
);

void main() {
  late _MockGetTeam getTeam;

  setUp(() => getTeam = _MockGetTeam());

  blocTest<AdminTeamBloc, AdminTeamState>(
    'loads the team',
    setUp: () => when(() => getTeam()).thenAnswer(
      (_) async =>
          const Success<List<AdminAccountEntity>>(<AdminAccountEntity>[_sara]),
    ),
    build: () => AdminTeamBloc(getTeam: getTeam),
    act: (bloc) => bloc.add(const LoadAdminTeam()),
    expect: () => <AdminTeamState>[
      const AdminTeamState(status: AdminTeamStatus.loading),
      const AdminTeamState(
        status: AdminTeamStatus.loaded,
        admins: <AdminAccountEntity>[_sara],
      ),
    ],
  );

  blocTest<AdminTeamBloc, AdminTeamState>(
    'a failed refresh keeps the message',
    setUp: () => when(() => getTeam()).thenAnswer(
      (_) async => const Error<List<AdminAccountEntity>>(
        ServerFailure(message: 'Down'),
      ),
    ),
    build: () => AdminTeamBloc(getTeam: getTeam),
    seed: () => const AdminTeamState(
      status: AdminTeamStatus.loaded,
      admins: <AdminAccountEntity>[_sara],
    ),
    act: (bloc) => bloc.add(const RefreshAdminTeam()),
    expect: () => <AdminTeamState>[
      const AdminTeamState(
        status: AdminTeamStatus.failure,
        admins: <AdminAccountEntity>[_sara],
        errorMessage: 'Down',
      ),
    ],
  );
}
