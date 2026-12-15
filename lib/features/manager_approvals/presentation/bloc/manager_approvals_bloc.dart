import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/usecases/get_pending_approvals_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_state.dart';

class ManagerApprovalsBloc
    extends Bloc<ManagerApprovalsEvent, ManagerApprovalsState> {
  ManagerApprovalsBloc({required GetPendingApprovalsUseCase getApprovals})
      : _getApprovals = getApprovals,
        super(const ManagerApprovalsState()) {
    on<LoadManagerApprovals>(_onLoad, transformer: droppable());
    on<RefreshManagerApprovals>(_onRefresh, transformer: droppable());
    on<ApprovalsFilterChanged>(_onFilterChanged);
  }

  final GetPendingApprovalsUseCase _getApprovals;

  Future<void> _onLoad(
    LoadManagerApprovals event,
    Emitter<ManagerApprovalsState> emit,
  ) async {
    emit(state.copyWith(status: ManagerApprovalsStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshManagerApprovals event,
    Emitter<ManagerApprovalsState> emit,
  ) async {
    if (state.overview == null) {
      emit(state.copyWith(status: ManagerApprovalsStatus.loading));
    }
    await _fetch(emit);
  }

  void _onFilterChanged(
    ApprovalsFilterChanged event,
    Emitter<ManagerApprovalsState> emit,
  ) {
    emit(state.copyWith(filter: () => event.kind));
  }

  Future<void> _fetch(Emitter<ManagerApprovalsState> emit) async {
    final result = await _getApprovals();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ManagerApprovalsStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (overview) => emit(
        state.copyWith(
          status: ManagerApprovalsStatus.loaded,
          overview: overview,
        ),
      ),
    );
  }
}
