import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';

abstract class ManagerModulesState extends Equatable {
  const ManagerModulesState();

  @override
  List<Object?> get props => const <Object?>[];
}

class ManagerModulesInitial extends ManagerModulesState {
  const ManagerModulesInitial();
}

class ManagerModulesLoading extends ManagerModulesState {
  const ManagerModulesLoading();
}

class ManagerModulesLoaded extends ManagerModulesState {
  const ManagerModulesLoaded({required this.modules});

  final List<ManagerModuleEntity> modules;

  @override
  List<Object?> get props => <Object?>[modules];
}

class ManagerModulesError extends ManagerModulesState {
  const ManagerModulesError({required this.message});

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
