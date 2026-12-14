import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/repositories/hotels_repository.dart';

/// Creates a hotel, or updates it when [HotelDraft.hotelId] is set.
class SubmitHotelUseCase {
  const SubmitHotelUseCase(this.repository);

  final HotelsRepository repository;

  Future<Result<void>> call(HotelDraft draft) => draft.isEditing
      ? repository.updateHotel(draft)
      : repository.createHotel(draft);
}
