import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';

abstract class ManagerHomeState extends Equatable {
  const ManagerHomeState();

  @override
  List<Object?> get props => const <Object?>[];
}

class ManagerHomeInitial extends ManagerHomeState {
  const ManagerHomeInitial();
}

class ManagerHomeLoading extends ManagerHomeState {
  const ManagerHomeLoading();
}

class ManagerHomeLoaded extends ManagerHomeState {
  const ManagerHomeLoaded({required this.overview});

  final ManagerHomeOverviewEntity overview;

  @override
  List<Object?> get props => <Object?>[overview];
}

class ManagerHomeError extends ManagerHomeState {
  const ManagerHomeError({required this.message});

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
