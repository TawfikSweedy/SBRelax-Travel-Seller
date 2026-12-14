import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';

abstract class HotelsRepository {
  Future<Result<List<HotelEntity>>> getHotels();

  Future<Result<void>> restoreHotel(String id);

  Future<Result<void>> deleteHotel(String id);

  Future<Result<void>> saveRoomInventory(List<HotelEntity> hotels);

  Future<Result<void>> createHotel(HotelDraft draft);

  Future<Result<void>> updateHotel(HotelDraft draft);
}
