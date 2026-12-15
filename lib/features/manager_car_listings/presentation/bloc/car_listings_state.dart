import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

enum CarListingsLoadStatus { initial, loading, loaded, failure }

class CarListingsState extends Equatable {
  const CarListingsState({
    this.status = CarListingsLoadStatus.initial,
    this.listings,
    this.query = '',
    this.filter,
    this.errorMessage,
  });

  final CarListingsLoadStatus status;
  final List<CarListingEntity>? listings;
  final String query;
  final CarListingStatus? filter;
  final String? errorMessage;

  /// Listings matching the status chip and the search text (reference, car,
  /// or agent company / email).
  List<CarListingEntity> get visibleListings {
    final q = query.trim().toLowerCase();
    return <CarListingEntity>[
      for (final car in listings ?? const <CarListingEntity>[])
        if ((filter == null || car.status == filter) &&
            (q.isEmpty ||
                <String>[
                  car.reference,
                  car.title,
                  car.agentCompany,
                  car.agentEmail,
                ].any((field) => field.toLowerCase().contains(q))))
          car,
    ];
  }

  CarListingsState copyWith({
    CarListingsLoadStatus? status,
    List<CarListingEntity>? listings,
    String? query,
    CarListingStatus? Function()? filter,
    String? Function()? errorMessage,
  }) =>
      CarListingsState(
        status: status ?? this.status,
        listings: listings ?? this.listings,
        query: query ?? this.query,
        filter: filter != null ? filter() : this.filter,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props =>
      <Object?>[status, listings, query, filter, errorMessage];
}
