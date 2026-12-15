import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/repositories/car_listings_repository.dart';

class GetCarListingsUseCase {
  const GetCarListingsUseCase(this.repository);

  final CarListingsRepository repository;

  Future<Result<List<CarListingEntity>>> call() => repository.getCarListings();
}

class GetCarListingUseCase {
  const GetCarListingUseCase(this.repository);

  final CarListingsRepository repository;

  Future<Result<CarListingDetailsEntity>> call(String id) =>
      repository.getCarListing(id);
}

class SaveCarDecisionUseCase {
  const SaveCarDecisionUseCase(this.repository);

  final CarListingsRepository repository;

  Future<Result<void>> call({
    required String id,
    required CarListingStatus status,
    required String notes,
  }) =>
      repository.saveCarDecision(id: id, status: status, notes: notes);
}
