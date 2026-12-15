import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/usecases/get_manager_modules_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_state.dart';

class _MockGetModules extends Mock implements GetManagerModulesUseCase {}

void main() {
  late _MockGetModules getModules;

  const modules = <ManagerModuleEntity>[
    ManagerModuleEntity(
      type: ManagerModuleType.eVisas,
      access: ModuleAccess.writeReply,
      pendingCount: 10,
    ),
  ];

  setUp(() => getModules = _MockGetModules());

  ManagerModulesBloc build() => ManagerModulesBloc(getModules: getModules);

  blocTest<ManagerModulesBloc, ManagerModulesState>(
    'load emits loading then loaded',
    setUp: () => when(() => getModules())
        .thenAnswer((_) async => const Success(modules)),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerModules()),
    expect: () => const <ManagerModulesState>[
      ManagerModulesLoading(),
      ManagerModulesLoaded(modules: modules),
    ],
  );

  blocTest<ManagerModulesBloc, ManagerModulesState>(
    'load emits an error on failure',
    setUp: () => when(() => getModules()).thenAnswer(
      (_) async => const Error(ServerFailure(message: 'boom')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerModules()),
    expect: () => const <ManagerModulesState>[
      ManagerModulesLoading(),
      ManagerModulesError(message: 'boom'),
    ],
  );

  blocTest<ManagerModulesBloc, ManagerModulesState>(
    'refresh keeps the grid on screen',
    setUp: () => when(() => getModules())
        .thenAnswer((_) async => const Success(modules)),
    build: build,
    seed: () => const ManagerModulesLoaded(modules: modules),
    act: (bloc) => bloc.add(const RefreshManagerModules()),
    expect: () => const <ManagerModulesState>[],
    verify: (_) => verify(() => getModules()).called(1),
  );
}
