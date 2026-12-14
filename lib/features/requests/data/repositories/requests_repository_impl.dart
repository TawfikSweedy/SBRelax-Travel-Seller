import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/requests/data/datasources/requests_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/repositories/requests_repository.dart';

class RequestsRepositoryImpl implements RequestsRepository {
  const RequestsRepositoryImpl({required this.remoteDataSource});

  final RequestsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<SellerRequest>>> getHotelRequests() =>
      _guard(remoteDataSource.getHotelRequests);

  @override
  Future<Result<List<SellerRequest>>> getCarRequests() =>
      _guard(remoteDataSource.getCarRequests);

  @override
  Future<Result<void>> acceptRequest(SellerRequest request, {String? note}) =>
      _guard(() => remoteDataSource.acceptRequest(request, note: note));

  @override
  Future<Result<void>> rejectRequest(
    SellerRequest request, {
    required String reasonId,
    String? message,
  }) =>
      _guard(
        () => remoteDataSource.rejectRequest(
          request,
          reasonId: reasonId,
          message: message,
        ),
      );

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
