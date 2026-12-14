import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/repositories/hotels_repository.dart';

class RestoreHotelUseCase {
  const RestoreHotelUseCase(this.repository);

  final HotelsRepository repository;

  Future<Result<void>> call(String id) => repository.restoreHotel(id);
}
