import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/usecases/get_home_overview_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_event.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required GetHomeOverviewUseCase getHomeOverviewUseCase})
      : _getHomeOverviewUseCase = getHomeOverviewUseCase,
        super(const HomeInitial()) {
    on<LoadHomeOverview>(_onLoad, transformer: droppable());
    on<RefreshHomeOverview>(_onLoad, transformer: droppable());
  }

  final GetHomeOverviewUseCase _getHomeOverviewUseCase;

  Future<void> _onLoad(
    HomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    final result = await _getHomeOverviewUseCase();
    result.fold(
      (failure) => emit(HomeError(message: failure.message)),
      (overview) => emit(HomeLoaded(overview: overview)),
    );
  }
}
