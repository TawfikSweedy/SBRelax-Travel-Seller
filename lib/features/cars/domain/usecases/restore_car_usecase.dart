import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/repositories/cars_repository.dart';

class RestoreCarUseCase {
  const RestoreCarUseCase(this.repository);

  final CarsRepository repository;

  Future<Result<void>> call(String id) => repository.restoreCar(id);
}
