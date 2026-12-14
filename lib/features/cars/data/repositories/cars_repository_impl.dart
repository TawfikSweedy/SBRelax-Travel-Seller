import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/cars/data/datasources/cars_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_draft.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/repositories/cars_repository.dart';

class CarsRepositoryImpl implements CarsRepository {
  const CarsRepositoryImpl({required this.remoteDataSource});

  final CarsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<CarEntity>>> getCars() => _guard(remoteDataSource.getCars);

  @override
  Future<Result<void>> restoreCar(String id) =>
      _guard(() => remoteDataSource.restoreCar(id));

  @override
  Future<Result<void>> deleteCar(String id) =>
      _guard(() => remoteDataSource.deleteCar(id));

  @override
  Future<Result<void>> createCar(CarDraft draft) =>
      _guard(() => remoteDataSource.createCar(draft));

  @override
  Future<Result<void>> updateCar(CarDraft draft) =>
      _guard(() => remoteDataSource.updateCar(draft));

  Future<Result<T>> _guard<T>(Future<T> Function() request) async {
    try {
      return Success<T>(await request());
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
