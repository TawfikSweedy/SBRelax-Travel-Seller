import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/usecases/business_setup_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_state.dart';

class BusinessSetupsBloc
    extends Bloc<BusinessSetupsEvent, BusinessSetupsState> {
  BusinessSetupsBloc({required GetBusinessSetupRequestsUseCase getRequests})
      : _getRequests = getRequests,
        super(const BusinessSetupsState()) {
    on<LoadBusinessSetups>(_onLoad, transformer: droppable());
    on<RefreshBusinessSetups>(_onRefresh, transformer: droppable());
    on<BusinessSetupsStatusFilterChanged>(_onFilterChanged);
  }

  final GetBusinessSetupRequestsUseCase _getRequests;

  Future<void> _onLoad(
    LoadBusinessSetups event,
    Emitter<BusinessSetupsState> emit,
  ) async {
    emit(state.copyWith(status: BusinessSetupsStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshBusinessSetups event,
    Emitter<BusinessSetupsState> emit,
  ) async {
    if (state.overview == null) {
      emit(state.copyWith(status: BusinessSetupsStatus.loading));
    }
    await _fetch(emit);
  }

  void _onFilterChanged(
    BusinessSetupsStatusFilterChanged event,
    Emitter<BusinessSetupsState> emit,
  ) {
    emit(state.copyWith(filter: () => event.status));
  }

  Future<void> _fetch(Emitter<BusinessSetupsState> emit) async {
    final result = await _getRequests();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BusinessSetupsStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (overview) => emit(
        state.copyWith(status: BusinessSetupsStatus.loaded, overview: overview),
      ),
    );
  }
}
