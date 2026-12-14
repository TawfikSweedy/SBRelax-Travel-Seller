import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';

abstract class HotelsEvent extends Equatable {
  const HotelsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class LoadHotels extends HotelsEvent {
  const LoadHotels();
}

class RefreshHotels extends HotelsEvent {
  const RefreshHotels();
}

class HotelsSearchChanged extends HotelsEvent {
  const HotelsSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

/// [status] null means "All".
class HotelsStatusFilterChanged extends HotelsEvent {
  const HotelsStatusFilterChanged(this.status);

  final HotelStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}

class RestoreHotelRequested extends HotelsEvent {
  const RestoreHotelRequested(this.hotelId);

  final String hotelId;

  @override
  List<Object?> get props => <Object?>[hotelId];
}

class DeleteHotelRequested extends HotelsEvent {
  const DeleteHotelRequested(this.hotelId);

  final String hotelId;

  @override
  List<Object?> get props => <Object?>[hotelId];
}

class RoomInventoryChanged extends HotelsEvent {
  const RoomInventoryChanged({
    required this.hotelId,
    required this.roomId,
    required this.delta,
  });

  final String hotelId;
  final String roomId;
  final int delta;

  @override
  List<Object?> get props => <Object?>[hotelId, roomId, delta];
}

class SaveInventoryRequested extends HotelsEvent {
  const SaveInventoryRequested();
}
