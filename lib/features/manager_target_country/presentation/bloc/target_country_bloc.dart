import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/network/target_country_scope.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/usecases/get_target_countries_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_state.dart';

/// The Manager app's target country, shared by every tab.
///
/// Keeps [TargetCountryScope] in step so admin requests carry the filter;
/// screens refresh when [TargetCountryState.selectedCode] changes.
class TargetCountryBloc extends Bloc<TargetCountryEvent, TargetCountryState> {
  TargetCountryBloc({
    required GetTargetCountriesUseCase getCountries,
    required TargetCountryScope scope,
  })  : _getCountries = getCountries,
        _scope = scope,
        super(TargetCountryState(selectedCode: scope.code)) {
    on<LoadTargetCountries>(_onLoad, transformer: droppable());
    on<TargetCountrySelected>(_onSelected);
  }

  final GetTargetCountriesUseCase _getCountries;
  final TargetCountryScope _scope;

  Future<void> _onLoad(
    LoadTargetCountries event,
    Emitter<TargetCountryState> emit,
  ) async {
    emit(state.copyWith(status: TargetCountriesStatus.loading));
    final result = await _getCountries();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: TargetCountriesStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (countries) => emit(
        state.copyWith(
          status: TargetCountriesStatus.loaded,
          countries: countries,
          errorMessage: () => null,
        ),
      ),
    );
  }

  void _onSelected(
    TargetCountrySelected event,
    Emitter<TargetCountryState> emit,
  ) {
    if (event.code == state.selectedCode) return;
    _scope.code = event.code;
    emit(state.copyWith(selectedCode: () => event.code));
  }

  /// Leaving the Manager app (sign-out) drops the filter.
  @override
  Future<void> close() {
    _scope.code = null;
    return super.close();
  }
}
