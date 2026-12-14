import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';

enum AddHotelStep { basicInfo, hotelDetails, roomDetails, photos }

enum AddHotelSubmitStatus { idle, submitting, success, failure }

class AddHotelState extends Equatable {
  const AddHotelState({
    this.hotelId,
    this.step = AddHotelStep.basicInfo,
    this.name = '',
    this.description = '',
    this.price,
    this.city = '',
    this.country = '',
    this.address = '',
    this.facilityIds = const <String>{},
    this.hasBeachfront,
    this.hasPrivateBeach,
    this.capacity = 10,
    this.rooms = const <HotelRoomDraft>[],
    this.photos = const <ListingPhoto>[],
    this.showErrors = false,
    this.submitStatus = AddHotelSubmitStatus.idle,
    this.errorMessage,
    this.formVersion = 0,
  });

  static const int minPhotos = 5;

  /// Set when editing an existing hotel.
  final String? hotelId;
  final AddHotelStep step;

  final String name;
  final String description;
  final num? price;
  final String city;
  final String country;
  final String address;

  final Set<String> facilityIds;

  /// Yes / No answers; null until the seller picks one.
  final bool? hasBeachfront;
  final bool? hasPrivateBeach;

  /// Total rooms in the hotel.
  final int capacity;
  final List<HotelRoomDraft> rooms;
  final List<ListingPhoto> photos;

  /// Show field errors for the current step (after a failed Next).
  final bool showErrors;
  final AddHotelSubmitStatus submitStatus;
  final String? errorMessage;

  /// Bumped when the form starts over, so text fields reset.
  final int formVersion;

  bool get isEditing => hotelId != null;
  bool get isSubmitting => submitStatus == AddHotelSubmitStatus.submitting;
  bool get isLastStep => step == AddHotelStep.photos;

  bool hasFacility(String id) => facilityIds.contains(id);

  HotelRoomDraft? room(String typeId) {
    for (final room in rooms) {
      if (room.typeId == typeId) return room;
    }
    return null;
  }

  /// Room types outside the presets (e.g. from an older listing).
  List<HotelRoomDraft> get customRooms =>
      rooms.where((r) => HotelCatalog.roomType(r.typeId) == null).toList();

  int get roomsTotal => rooms.fold<int>(0, (sum, r) => sum + r.roomsCount);

  // Step 1
  bool get isNameInvalid => name.trim().isEmpty;
  bool get isDescriptionInvalid => description.trim().isEmpty;
  bool get isPriceInvalid => price == null || price! <= 0;
  bool get isLocationInvalid =>
      city.trim().isEmpty || country.trim().isEmpty || address.trim().isEmpty;

  // Step 3
  bool get hasNoRooms => rooms.isEmpty;
  bool isRoomPriceInvalid(HotelRoomDraft room) => room.pricePerNightUsd <= 0;
  bool get roomsExceedCapacity => roomsTotal > capacity;

  // Step 4
  bool get hasTooFewPhotos => photos.length < minPhotos;

  bool isStepValid(AddHotelStep step) => switch (step) {
        AddHotelStep.basicInfo => !isNameInvalid &&
            !isDescriptionInvalid &&
            !isPriceInvalid &&
            !isLocationInvalid,
        AddHotelStep.hotelDetails => true,
        AddHotelStep.roomDetails =>
          !hasNoRooms && !roomsExceedCapacity && !rooms.any(isRoomPriceInvalid),
        AddHotelStep.photos => !hasTooFewPhotos,
      };

  HotelDraft toDraft() => HotelDraft(
        hotelId: hotelId,
        name: name.trim(),
        description: description.trim(),
        priceUsd: price ?? 0,
        city: city.trim(),
        country: country.trim(),
        address: address.trim(),
        facilityIds: facilityIds,
        capacity: capacity,
        rooms: rooms,
        photos: photos,
      );

  AddHotelState copyWith({
    AddHotelStep? step,
    String? name,
    String? description,
    num? Function()? price,
    String? city,
    String? country,
    String? address,
    Set<String>? facilityIds,
    bool? hasBeachfront,
    bool? hasPrivateBeach,
    int? capacity,
    List<HotelRoomDraft>? rooms,
    List<ListingPhoto>? photos,
    bool? showErrors,
    AddHotelSubmitStatus? submitStatus,
    String? errorMessage,
  }) {
    return AddHotelState(
      hotelId: hotelId,
      step: step ?? this.step,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price != null ? price() : this.price,
      city: city ?? this.city,
      country: country ?? this.country,
      address: address ?? this.address,
      facilityIds: facilityIds ?? this.facilityIds,
      hasBeachfront: hasBeachfront ?? this.hasBeachfront,
      hasPrivateBeach: hasPrivateBeach ?? this.hasPrivateBeach,
      capacity: capacity ?? this.capacity,
      rooms: rooms ?? this.rooms,
      photos: photos ?? this.photos,
      showErrors: showErrors ?? this.showErrors,
      submitStatus: submitStatus ?? this.submitStatus,
      // One-shot: dropped unless given again.
      errorMessage: errorMessage,
      formVersion: formVersion,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        hotelId,
        step,
        name,
        description,
        price,
        city,
        country,
        address,
        facilityIds,
        hasBeachfront,
        hasPrivateBeach,
        capacity,
        rooms,
        photos,
        showErrors,
        submitStatus,
        errorMessage,
        formVersion,
      ];
}
