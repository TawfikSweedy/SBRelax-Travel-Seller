import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_draft.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/repositories/cars_repository.dart';

/// Creates a car, or updates it when the draft has a car id.
class SubmitCarUseCase {
  const SubmitCarUseCase(this.repository);

  final CarsRepository repository;

  Future<Result<void>> call(CarDraft draft) => draft.isEditing
      ? repository.updateCar(draft)
      : repository.createCar(draft);
}
