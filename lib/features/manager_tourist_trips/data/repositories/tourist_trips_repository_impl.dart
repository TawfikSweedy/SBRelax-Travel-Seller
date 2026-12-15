import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/data/datasources/tourist_trips_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/repositories/tourist_trips_repository.dart';

class TouristTripsRepositoryImpl implements TouristTripsRepository {
  const TouristTripsRepositoryImpl({required this.remoteDataSource});

  final TouristTripsRemoteDataSource remoteDataSource;

  @override
  Future<Result<TouristPlacesOverviewEntity>> getPlaces() =>
      _guard<TouristPlacesOverviewEntity>(remoteDataSource.getPlaces);

  @override
  Future<Result<TouristPlaceDetailsEntity>> getPlace(String id) =>
      _guard<TouristPlaceDetailsEntity>(() => remoteDataSource.getPlace(id));

  @override
  Future<Result<void>> setPlaceActive(String id, {required bool isActive}) =>
      _guard<void>(
        () => remoteDataSource.setPlaceActive(id, isActive: isActive),
      );

  @override
  Future<Result<void>> deletePlace(String id) =>
      _guard<void>(() => remoteDataSource.deletePlace(id));

  @override
  Future<Result<List<TourInquiryEntity>>> getInquiries() =>
      _guard<List<TourInquiryEntity>>(remoteDataSource.getInquiries);

  @override
  Future<Result<TourInquiryDetailsEntity>> getInquiry(String id) =>
      _guard<TourInquiryDetailsEntity>(() => remoteDataSource.getInquiry(id));

  @override
  Future<Result<void>> updateInquiryStatus(
    String id,
    TourInquiryStatus status,
  ) =>
      _guard<void>(() => remoteDataSource.updateInquiryStatus(id, status));

  @override
  Future<Result<void>> deleteInquiry(String id) =>
      _guard<void>(() => remoteDataSource.deleteInquiry(id));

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
