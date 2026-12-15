import 'package:equatable/equatable.dart';

abstract class ManagerHomeEvent extends Equatable {
  const ManagerHomeEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class LoadManagerHome extends ManagerHomeEvent {
  const LoadManagerHome();
}

/// Pull-to-refresh and the hero refresh button: keeps the data on screen.
class RefreshManagerHome extends ManagerHomeEvent {
  const RefreshManagerHome();
}
