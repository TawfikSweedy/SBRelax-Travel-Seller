import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/shared/models/listing_photo.dart';

abstract class AddHotelEvent extends Equatable {
  const AddHotelEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

// --- Step 1: basic info ------------------------------------------------------

class AddHotelNameChanged extends AddHotelEvent {
  const AddHotelNameChanged(this.name);

  final String name;

  @override
  List<Object?> get props => <Object?>[name];
}

class AddHotelDescriptionChanged extends AddHotelEvent {
  const AddHotelDescriptionChanged(this.description);

  final String description;

  @override
  List<Object?> get props => <Object?>[description];
}

/// [price] is the raw text from the field.
class AddHotelPriceChanged extends AddHotelEvent {
  const AddHotelPriceChanged(this.price);

  final String price;

  @override
  List<Object?> get props => <Object?>[price];
}

class AddHotelLocationChanged extends AddHotelEvent {
  const AddHotelLocationChanged({
    required this.city,
    required this.country,
    required this.address,
  });

  final String city;
  final String country;
  final String address;

  @override
  List<Object?> get props => <Object?>[city, country, address];
}

// --- Step 2: hotel details ---------------------------------------------------

class AddHotelFacilityToggled extends AddHotelEvent {
  const AddHotelFacilityToggled(this.facilityId);

  final String facilityId;

  @override
  List<Object?> get props => <Object?>[facilityId];
}

class AddHotelBeachfrontChanged extends AddHotelEvent {
  const AddHotelBeachfrontChanged({required this.value});

  final bool value;

  @override
  List<Object?> get props => <Object?>[value];
}

class AddHotelPrivateBeachChanged extends AddHotelEvent {
  const AddHotelPrivateBeachChanged({required this.value});

  final bool value;

  @override
  List<Object?> get props => <Object?>[value];
}

// --- Step 3: rooms -----------------------------------------------------------

class AddHotelCapacityChanged extends AddHotelEvent {
  const AddHotelCapacityChanged(this.delta);

  final int delta;

  @override
  List<Object?> get props => <Object?>[delta];
}

/// Adds the room type, or removes it when it's there and nothing is booked.
class AddHotelRoomTypeToggled extends AddHotelEvent {
  const AddHotelRoomTypeToggled(this.type);

  final CatalogItem type;

  @override
  List<Object?> get props => <Object?>[type];
}

class AddHotelRoomPriceChanged extends AddHotelEvent {
  const AddHotelRoomPriceChanged(this.typeId, this.price);

  final String typeId;
  final String price;

  @override
  List<Object?> get props => <Object?>[typeId, price];
}

class AddHotelRoomCountChanged extends AddHotelEvent {
  const AddHotelRoomCountChanged(this.typeId, this.delta);

  final String typeId;
  final int delta;

  @override
  List<Object?> get props => <Object?>[typeId, delta];
}

class AddHotelRoomGuestsChanged extends AddHotelEvent {
  const AddHotelRoomGuestsChanged(this.typeId, this.delta);

  final String typeId;
  final int delta;

  @override
  List<Object?> get props => <Object?>[typeId, delta];
}

// --- Step 4: photos ----------------------------------------------------------

class AddHotelPhotosAdded extends AddHotelEvent {
  const AddHotelPhotosAdded(this.paths);

  final List<String> paths;

  @override
  List<Object?> get props => <Object?>[paths];
}

class AddHotelPhotoRemoved extends AddHotelEvent {
  const AddHotelPhotoRemoved(this.photo);

  final ListingPhoto photo;

  @override
  List<Object?> get props => <Object?>[photo];
}

// --- Navigation --------------------------------------------------------------

/// Next step when the current one is valid; submits after the last step.
class AddHotelNextPressed extends AddHotelEvent {
  const AddHotelNextPressed();
}

/// Previous step; ignored on the first step (the screen closes instead).
class AddHotelBackPressed extends AddHotelEvent {
  const AddHotelBackPressed();
}

/// "Submit Another": a blank form.
class AddHotelStartedOver extends AddHotelEvent {
  const AddHotelStartedOver();
}
