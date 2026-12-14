import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/repositories/requests_repository.dart';

class AcceptRequestUseCase {
  const AcceptRequestUseCase(this.repository);

  final RequestsRepository repository;

  Future<Result<void>> call(SellerRequest request, {String? note}) =>
      repository.acceptRequest(request, note: note);
}

class RejectRequestUseCase {
  const RejectRequestUseCase(this.repository);

  final RequestsRepository repository;

  Future<Result<void>> call(
    SellerRequest request, {
    required String reasonId,
    String? message,
  }) =>
      repository.rejectRequest(request, reasonId: reasonId, message: message);
}
