import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';

enum TouristPlaceDetailsStatus { initial, loading, loaded, failure }

class TouristPlaceDetailsState extends Equatable {
  const TouristPlaceDetailsState({
    this.status = TouristPlaceDetailsStatus.initial,
    this.details,
    this.errorMessage,
  });

  final TouristPlaceDetailsStatus status;
  final TouristPlaceDetailsEntity? details;
  final String? errorMessage;

  @override
  List<Object?> get props => <Object?>[status, details, errorMessage];
}
