import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';

abstract class RequestsRepository {
  /// Hotel booking requests, newest first.
  Future<Result<List<SellerRequest>>> getHotelRequests();

  /// Car rental requests, newest first.
  Future<Result<List<SellerRequest>>> getCarRequests();

  Future<Result<void>> acceptRequest(SellerRequest request, {String? note});

  Future<Result<void>> rejectRequest(
    SellerRequest request, {
    required String reasonId,
    String? message,
  });
}
