import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/repositories/requests_repository.dart';

/// Requests of one [RequestKind].
class GetRequestsUseCase {
  const GetRequestsUseCase(this.repository);

  final RequestsRepository repository;

  Future<Result<List<SellerRequest>>> call(RequestKind kind) =>
      kind == RequestKind.hotel
          ? repository.getHotelRequests()
          : repository.getCarRequests();
}
