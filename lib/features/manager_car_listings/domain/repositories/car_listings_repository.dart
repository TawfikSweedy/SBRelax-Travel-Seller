import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

abstract class CarListingsRepository {
  Future<Result<List<CarListingEntity>>> getCarListings();

  Future<Result<CarListingDetailsEntity>> getCarListing(String id);

  Future<Result<void>> saveCarDecision({
    required String id,
    required CarListingStatus status,
    required String notes,
  });
}
