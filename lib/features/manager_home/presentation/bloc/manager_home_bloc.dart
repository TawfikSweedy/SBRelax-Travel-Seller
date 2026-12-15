import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/usecases/get_manager_home_overview_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_state.dart';

class ManagerHomeBloc extends Bloc<ManagerHomeEvent, ManagerHomeState> {
  ManagerHomeBloc({required GetManagerHomeOverviewUseCase getOverview})
      : _getOverview = getOverview,
        super(const ManagerHomeInitial()) {
    on<LoadManagerHome>(_onLoad, transformer: droppable());
    on<RefreshManagerHome>(_onRefresh, transformer: droppable());
  }

  final GetManagerHomeOverviewUseCase _getOverview;

  Future<void> _onLoad(
    LoadManagerHome event,
    Emitter<ManagerHomeState> emit,
  ) async {
    emit(const ManagerHomeLoading());
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshManagerHome event,
    Emitter<ManagerHomeState> emit,
  ) async {
    if (state is! ManagerHomeLoaded) emit(const ManagerHomeLoading());
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<ManagerHomeState> emit) async {
    final result = await _getOverview();
    result.fold(
      (failure) => emit(ManagerHomeError(message: failure.message)),
      (overview) => emit(ManagerHomeLoaded(overview: overview)),
    );
  }
}
