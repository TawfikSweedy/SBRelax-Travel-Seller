import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';

sealed class CarsEvent extends Equatable {
  const CarsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadCars extends CarsEvent {
  const LoadCars();
}

final class RefreshCars extends CarsEvent {
  const RefreshCars();
}

final class CarsSearchChanged extends CarsEvent {
  const CarsSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

/// null [status] means "All statuses".
final class CarsStatusFilterChanged extends CarsEvent {
  const CarsStatusFilterChanged(this.status);

  final CarStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}

/// From the filter sheet; null means "any".
final class CarsAttributeFiltersChanged extends CarsEvent {
  const CarsAttributeFiltersChanged({this.transmission, this.fuelType});

  final CarTransmission? transmission;
  final CarFuelType? fuelType;

  @override
  List<Object?> get props => <Object?>[transmission, fuelType];
}

final class RestoreCarRequested extends CarsEvent {
  const RestoreCarRequested(this.carId);

  final String carId;

  @override
  List<Object?> get props => <Object?>[carId];
}

final class DeleteCarRequested extends CarsEvent {
  const DeleteCarRequested(this.carId);

  final String carId;

  @override
  List<Object?> get props => <Object?>[carId];
}
