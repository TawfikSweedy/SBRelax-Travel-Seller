import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/usecases/roles_permissions_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_state.dart';

class _MockGet extends Mock implements GetAdminPermissionsUseCase {}

class _MockUpdate extends Mock implements UpdateAdminPermissionsUseCase {}

class _FakeUpdate extends Fake implements AdminPermissionsUpdate {}

const AdminAccountEntity _omar = AdminAccountEntity(
  id: 'omar',
  fullName: 'Omar Haddad',
  jobTitle: 'Visa Specialist',
  email: 'omar.h@sbrelaxtravel.com',
  role: AdminRole.admin,
  isActive: true,
  isCurrentUser: false,
);

AdminPermissionsEntity _details(AccessLevel viewer) => AdminPermissionsEntity(
      admin: _omar,
      viewerAccess: viewer,
      jobTitle: 'Visa Specialist',
      jobTitlePresets: const <String>['Flight Specialist'],
      countries: const <AllowedCountryEntity>[
        AllowedCountryEntity(code: 'EG', name: 'Egypt'),
        AllowedCountryEntity(code: 'OM', name: 'Oman'),
      ],
      allowedCountryCodes: const <String>{'OM'},
      modules: const <ModulePermissionEntity>[
        ModulePermissionEntity(
          key: 'e_visas',
          name: 'E-Visas',
          level: AccessLevel.write,
        ),
      ],
    );

void main() {
  late _MockGet getPermissions;
  late _MockUpdate updatePermissions;

  setUpAll(() => registerFallbackValue(_FakeUpdate()));

  setUp(() {
    getPermissions = _MockGet();
    updatePermissions = _MockUpdate();
  });

  AdminPermissionsBloc build(AccessLevel viewer) {
    when(() => getPermissions('omar')).thenAnswer(
      (_) async => Success<AdminPermissionsEntity>(_details(viewer)),
    );
    return AdminPermissionsBloc(
      getPermissions: getPermissions,
      updatePermissions: updatePermissions,
    );
  }

  test('a read-only viewer cannot change anything', () async {
    final bloc = build(AccessLevel.read)
      ..add(const LoadAdminPermissions('omar'));
    await bloc.stream.firstWhere((s) => s.details != null);
    bloc
      ..add(const JobTitleChanged('Ops'))
      ..add(const AllowedCountryToggled('EG'))
      ..add(const ModuleLevelChanged('e_visas', AccessLevel.none))
      ..add(const SavePermissionsRequested());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.jobTitle, 'Visa Specialist');
    expect(bloc.state.allowedCountryCodes, <String>{'OM'});
    expect(bloc.state.isDirty, isFalse);
    verifyNever(() => updatePermissions(any(), any()));
    await bloc.close();
  });

  test('edits are tracked and saved', () async {
    when(() => updatePermissions('omar', any()))
        .thenAnswer((_) async => const Success<void>(null));
    final bloc = build(AccessLevel.write)
      ..add(const LoadAdminPermissions('omar'));
    await bloc.stream.firstWhere((s) => s.details != null);

    bloc
      ..add(const JobTitleChanged('  Flight Specialist '))
      ..add(const AllCountriesToggled())
      ..add(const ModuleLevelChanged('e_visas', AccessLevel.read));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.isDirty, isTrue);
    expect(bloc.state.allCountriesSelected, isTrue);

    bloc.add(const SavePermissionsRequested());
    await bloc.stream.firstWhere((s) => s.saved);
    final sent = verify(() => updatePermissions('omar', captureAny()))
        .captured
        .single as AdminPermissionsUpdate;
    expect(
      sent,
      const AdminPermissionsUpdate(
        jobTitle: 'Flight Specialist',
        allowedCountryCodes: <String>{'EG', 'OM'},
        moduleLevels: <String, AccessLevel>{'e_visas': AccessLevel.read},
      ),
    );
    await bloc.close();
  });

  test('an empty title or no countries stops the save', () async {
    final bloc = build(AccessLevel.write)
      ..add(const LoadAdminPermissions('omar'));
    await bloc.stream.firstWhere((s) => s.details != null);

    bloc
      ..add(const JobTitleChanged(' '))
      ..add(const SavePermissionsRequested());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.inputError, PermissionsInputError.jobTitle);

    bloc
      ..add(const JobTitleChanged('Ops'))
      ..add(const AllowedCountryToggled('OM'))
      ..add(const SavePermissionsRequested());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.inputError, PermissionsInputError.countries);

    bloc.add(const AllowedCountryToggled('EG'));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.inputError, isNull);
    verifyNever(() => updatePermissions(any(), any()));
    await bloc.close();
  });

  blocTest<AdminPermissionsBloc, AdminPermissionsState>(
    'a failed save keeps the edits and shows the error',
    setUp: () => when(() => updatePermissions('omar', any())).thenAnswer(
      (_) async => const Error<void>(ServerFailure(message: 'Denied')),
    ),
    build: () => build(AccessLevel.write),
    seed: () => AdminPermissionsState(
      status: AdminPermissionsStatus.loaded,
      details: _details(AccessLevel.write),
      jobTitle: 'Ops',
      allowedCountryCodes: const <String>{'OM'},
    ),
    act: (bloc) => bloc.add(const SavePermissionsRequested()),
    skip: 1,
    expect: () => <AdminPermissionsState>[
      AdminPermissionsState(
        status: AdminPermissionsStatus.loaded,
        details: _details(AccessLevel.write),
        jobTitle: 'Ops',
        allowedCountryCodes: const <String>{'OM'},
        saveError: 'Denied',
      ),
    ],
  );
}
