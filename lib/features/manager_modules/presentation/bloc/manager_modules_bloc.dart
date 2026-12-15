import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/usecases/get_manager_modules_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_state.dart';

class ManagerModulesBloc
    extends Bloc<ManagerModulesEvent, ManagerModulesState> {
  ManagerModulesBloc({required GetManagerModulesUseCase getModules})
      : _getModules = getModules,
        super(const ManagerModulesInitial()) {
    on<LoadManagerModules>(_onLoad, transformer: droppable());
    on<RefreshManagerModules>(_onRefresh, transformer: droppable());
  }

  final GetManagerModulesUseCase _getModules;

  Future<void> _onLoad(
    LoadManagerModules event,
    Emitter<ManagerModulesState> emit,
  ) async {
    emit(const ManagerModulesLoading());
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshManagerModules event,
    Emitter<ManagerModulesState> emit,
  ) async {
    if (state is! ManagerModulesLoaded) emit(const ManagerModulesLoading());
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<ManagerModulesState> emit) async {
    final result = await _getModules();
    result.fold(
      (failure) => emit(ManagerModulesError(message: failure.message)),
      (modules) => emit(ManagerModulesLoaded(modules: modules)),
    );
  }
}
