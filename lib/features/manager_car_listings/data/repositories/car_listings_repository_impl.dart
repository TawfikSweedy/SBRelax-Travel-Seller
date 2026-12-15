import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/data/datasources/car_listings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/repositories/car_listings_repository.dart';

class CarListingsRepositoryImpl implements CarListingsRepository {
  const CarListingsRepositoryImpl({required this.remoteDataSource});

  final CarListingsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<CarListingEntity>>> getCarListings() =>
      _guard<List<CarListingEntity>>(remoteDataSource.getCarListings);

  @override
  Future<Result<CarListingDetailsEntity>> getCarListing(String id) =>
      _guard<CarListingDetailsEntity>(() => remoteDataSource.getCarListing(id));

  @override
  Future<Result<void>> saveCarDecision({
    required String id,
    required CarListingStatus status,
    required String notes,
  }) =>
      _guard<void>(
        () => remoteDataSource.saveCarDecision(
          id: id,
          status: status,
          notes: notes,
        ),
      );

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Success<T>(await call());
    } on ServerException catch (e) {
      return Error<T>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<T>(NetworkFailure(message: e.message));
    } catch (_) {
      return Error<T>(const UnexpectedFailure());
    }
  }
}
