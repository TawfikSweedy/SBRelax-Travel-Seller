import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/usecases/roles_permissions_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_state.dart';

class AdminTeamBloc extends Bloc<AdminTeamEvent, AdminTeamState> {
  AdminTeamBloc({required GetAdminTeamUseCase getTeam})
      : _getTeam = getTeam,
        super(const AdminTeamState()) {
    on<LoadAdminTeam>(_onLoad, transformer: droppable());
    on<RefreshAdminTeam>(_onRefresh, transformer: droppable());
  }

  final GetAdminTeamUseCase _getTeam;

  Future<void> _onLoad(LoadAdminTeam event, Emitter<AdminTeamState> emit) {
    emit(state.copyWith(status: AdminTeamStatus.loading));
    return _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshAdminTeam event,
    Emitter<AdminTeamState> emit,
  ) {
    if (state.status != AdminTeamStatus.loaded) {
      emit(state.copyWith(status: AdminTeamStatus.loading));
    }
    return _fetch(emit);
  }

  Future<void> _fetch(Emitter<AdminTeamState> emit) async {
    final result = await _getTeam();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AdminTeamStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (admins) => emit(
        state.copyWith(
          status: AdminTeamStatus.loaded,
          admins: admins,
          errorMessage: () => null,
        ),
      ),
    );
  }
}
