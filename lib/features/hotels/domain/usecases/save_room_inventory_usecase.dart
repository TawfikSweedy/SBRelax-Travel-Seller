import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/repositories/hotels_repository.dart';

class SaveRoomInventoryUseCase {
  const SaveRoomInventoryUseCase(this.repository);

  final HotelsRepository repository;

  Future<Result<void>> call(List<HotelEntity> hotels) =>
      repository.saveRoomInventory(hotels);
}
