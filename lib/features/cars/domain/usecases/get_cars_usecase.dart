import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/repositories/cars_repository.dart';

class GetCarsUseCase {
  const GetCarsUseCase(this.repository);

  final CarsRepository repository;

  Future<Result<List<CarEntity>>> call() => repository.getCars();
}
