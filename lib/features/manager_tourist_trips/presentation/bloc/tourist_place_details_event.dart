import 'package:equatable/equatable.dart';

sealed class TouristPlaceDetailsEvent extends Equatable {
  const TouristPlaceDetailsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadTouristPlaceDetails extends TouristPlaceDetailsEvent {
  const LoadTouristPlaceDetails(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}
