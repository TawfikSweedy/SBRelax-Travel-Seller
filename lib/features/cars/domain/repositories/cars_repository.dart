import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_draft.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';

abstract class CarsRepository {
  Future<Result<List<CarEntity>>> getCars();

  Future<Result<void>> restoreCar(String id);

  Future<Result<void>> deleteCar(String id);

  Future<Result<void>> createCar(CarDraft draft);

  Future<Result<void>> updateCar(CarDraft draft);
}
