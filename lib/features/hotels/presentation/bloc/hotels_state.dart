import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';

enum HotelsStatus { initial, loading, loaded, failure }

/// One-shot outcomes the UI reports (e.g. with a SnackBar).
enum HotelsFeedback { inventorySaved, hotelRestored, hotelDeleted }

class HotelsState extends Equatable {
  const HotelsState({
    this.status = HotelsStatus.initial,
    this.hotels = const <HotelEntity>[],
    this.searchQuery = '',
    this.statusFilter,
    this.roomDrafts = const <String, int>{},
    this.isSavingInventory = false,
    this.busyHotelIds = const <String>{},
    this.errorMessage,
    this.feedback,
    this.actionError,
  });

  final HotelsStatus status;
  final List<HotelEntity> hotels;
  final String searchQuery;

  /// null means "All".
  final HotelStatus? statusFilter;

  /// Unsaved available-room counts, keyed by [draftKey].
  final Map<String, int> roomDrafts;
  final bool isSavingInventory;

  /// Hotels with a restore/delete request in flight.
  final Set<String> busyHotelIds;

  /// Message for a failed initial load.
  final String? errorMessage;

  /// One-shot fields: not carried over by [copyWith].
  final HotelsFeedback? feedback;
  final String? actionError;

  static String draftKey(String hotelId, String roomId) => '$hotelId/$roomId';

  int countFor(HotelStatus? status) => status == null
      ? hotels.length
      : hotels.where((h) => h.status == status).length;

  List<HotelEntity> get filteredHotels {
    final query = searchQuery.trim().toLowerCase();
    return hotels.where((h) {
      if (statusFilter != null && h.status != statusFilter) return false;
      if (query.isEmpty) return true;
      return h.name.toLowerCase().contains(query) ||
          h.location.toLowerCase().contains(query) ||
          h.referenceCode.toLowerCase().contains(query);
    }).toList();
  }

  int availableRooms(String hotelId, RoomInventoryItemEntity room) =>
      roomDrafts[draftKey(hotelId, room.id)] ?? room.availableRooms;

  /// Hotels that have room types, with unsaved drafts applied.
  List<HotelEntity> get inventoryHotels =>
      hotels.where((h) => h.rooms.isNotEmpty).map(_withDrafts).toList();

  int get inventoryTotalRooms =>
      inventoryHotels.fold<int>(0, (sum, h) => sum + h.totalRooms);

  bool get hasInventoryChanges => roomDrafts.isNotEmpty;

  /// Hotels whose rooms differ from the server copy, drafts applied.
  List<HotelEntity> get changedInventoryHotels => hotels
      .where(
        (h) => h.rooms.any(
          (r) => roomDrafts.containsKey(draftKey(h.id, r.id)),
        ),
      )
      .map(_withDrafts)
      .toList();

  HotelEntity? hotelById(String id) {
    for (final hotel in hotels) {
      if (hotel.id == id) return hotel;
    }
    return null;
  }

  HotelEntity _withDrafts(HotelEntity hotel) => hotel.copyWith(
        rooms: hotel.rooms
            .map(
              (r) => r.copyWith(availableRooms: availableRooms(hotel.id, r)),
            )
            .toList(),
      );

  HotelsState copyWith({
    HotelsStatus? status,
    List<HotelEntity>? hotels,
    String? searchQuery,
    HotelStatus? Function()? statusFilter,
    Map<String, int>? roomDrafts,
    bool? isSavingInventory,
    Set<String>? busyHotelIds,
    String? Function()? errorMessage,
    HotelsFeedback? feedback,
    String? actionError,
  }) {
    return HotelsState(
      status: status ?? this.status,
      hotels: hotels ?? this.hotels,
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilter: statusFilter != null ? statusFilter() : this.statusFilter,
      roomDrafts: roomDrafts ?? this.roomDrafts,
      isSavingInventory: isSavingInventory ?? this.isSavingInventory,
      busyHotelIds: busyHotelIds ?? this.busyHotelIds,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      feedback: feedback,
      actionError: actionError,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        hotels,
        searchQuery,
        statusFilter,
        roomDrafts,
        isSavingInventory,
        busyHotelIds,
        errorMessage,
        feedback,
        actionError,
      ];
}
