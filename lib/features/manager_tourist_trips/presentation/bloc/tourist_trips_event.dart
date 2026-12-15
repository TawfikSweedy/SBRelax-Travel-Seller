import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';

sealed class TouristTripsEvent extends Equatable {
  const TouristTripsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadTouristTrips extends TouristTripsEvent {
  const LoadTouristTrips();
}

/// Reloads without hiding the current lists, e.g. on pull-to-refresh.
final class RefreshTouristTrips extends TouristTripsEvent {
  const RefreshTouristTrips();
}

final class TouristTripsTabChanged extends TouristTripsEvent {
  const TouristTripsTabChanged(this.tab);

  final TouristTripsTab tab;

  @override
  List<Object?> get props => <Object?>[tab];
}

/// `null` shows every country.
final class PlaceCountryChanged extends TouristTripsEvent {
  const PlaceCountryChanged(this.country);

  final String? country;

  @override
  List<Object?> get props => <Object?>[country];
}

/// `null` shows every category.
final class PlaceCategoryChanged extends TouristTripsEvent {
  const PlaceCategoryChanged(this.category);

  final TouristPlaceCategory? category;

  @override
  List<Object?> get props => <Object?>[category];
}

final class PlaceFilterChanged extends TouristTripsEvent {
  const PlaceFilterChanged(this.filter);

  final PlaceFilter filter;

  @override
  List<Object?> get props => <Object?>[filter];
}

/// `null` shows every status.
final class InquiryFilterChanged extends TouristTripsEvent {
  const InquiryFilterChanged(this.status);

  final TourInquiryStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}

final class PlaceActiveToggled extends TouristTripsEvent {
  const PlaceActiveToggled(this.placeId, {required this.isActive});

  final String placeId;
  final bool isActive;

  @override
  List<Object?> get props => <Object?>[placeId, isActive];
}

/// Sent after the user confirms.
final class PlaceDeleteRequested extends TouristTripsEvent {
  const PlaceDeleteRequested(this.placeId);

  final String placeId;

  @override
  List<Object?> get props => <Object?>[placeId];
}

final class InquiryStatusChangeRequested extends TouristTripsEvent {
  const InquiryStatusChangeRequested(this.inquiryId, this.status);

  final String inquiryId;
  final TourInquiryStatus status;

  @override
  List<Object?> get props => <Object?>[inquiryId, status];
}

/// Sent after the user confirms.
final class InquiryDeleteRequested extends TouristTripsEvent {
  const InquiryDeleteRequested(this.inquiryId);

  final String inquiryId;

  @override
  List<Object?> get props => <Object?>[inquiryId];
}
