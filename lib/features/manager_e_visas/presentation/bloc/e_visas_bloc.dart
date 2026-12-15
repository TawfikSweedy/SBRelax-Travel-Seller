import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/usecases/e_visa_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_state.dart';

class EVisasBloc extends Bloc<EVisasEvent, EVisasState> {
  EVisasBloc({required GetEVisaApplicationsUseCase getApplications})
      : _getApplications = getApplications,
        super(const EVisasState()) {
    on<LoadEVisas>(_onLoad, transformer: droppable());
    on<RefreshEVisas>(_onRefresh, transformer: droppable());
    on<EVisasStatusFilterChanged>(_onFilterChanged);
  }

  final GetEVisaApplicationsUseCase _getApplications;

  Future<void> _onLoad(LoadEVisas event, Emitter<EVisasState> emit) async {
    emit(state.copyWith(status: EVisasStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshEVisas event,
    Emitter<EVisasState> emit,
  ) async {
    if (state.overview == null) {
      emit(state.copyWith(status: EVisasStatus.loading));
    }
    await _fetch(emit);
  }

  void _onFilterChanged(
    EVisasStatusFilterChanged event,
    Emitter<EVisasState> emit,
  ) {
    emit(state.copyWith(filter: () => event.status));
  }

  Future<void> _fetch(Emitter<EVisasState> emit) async {
    final result = await _getApplications();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: EVisasStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (overview) => emit(
        state.copyWith(status: EVisasStatus.loaded, overview: overview),
      ),
    );
  }
}
