import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/observability/talker_service.dart';

class TalkerBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    TalkerService.debug('[BLoC Event] ${bloc.runtimeType}: $event');
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    TalkerService.debug(
      '[BLoC Transition] ${bloc.runtimeType}: '
      '${transition.currentState.runtimeType} -> '
      '${transition.nextState.runtimeType}',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    TalkerService.error('[BLoC Error] ${bloc.runtimeType}', error, stackTrace);
  }
}
