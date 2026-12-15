import 'package:equatable/equatable.dart';

abstract class ManagerModulesEvent extends Equatable {
  const ManagerModulesEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class LoadManagerModules extends ManagerModulesEvent {
  const LoadManagerModules();
}

class RefreshManagerModules extends ManagerModulesEvent {
  const RefreshManagerModules();
}
