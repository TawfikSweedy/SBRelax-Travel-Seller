import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';

enum CarsStatus { initial, loading, loaded, failure }

/// One-shot outcomes the UI reports (e.g. with a SnackBar).
enum CarsFeedback { carRestored, carDeleted }

class CarsState extends Equatable {
  const CarsState({
    this.status = CarsStatus.initial,
    this.cars = const <CarEntity>[],
    this.searchQuery = '',
    this.statusFilter,
    this.transmissionFilter,
    this.fuelFilter,
    this.busyCarIds = const <String>{},
    this.errorMessage,
    this.feedback,
    this.actionError,
  });

  final CarsStatus status;
  final List<CarEntity> cars;
  final String searchQuery;

  /// null means "All statuses".
  final CarStatus? statusFilter;
  final CarTransmission? transmissionFilter;
  final CarFuelType? fuelFilter;

  /// Cars with a restore/delete request in flight.
  final Set<String> busyCarIds;

  /// Message for a failed initial load.
  final String? errorMessage;

  /// One-shot fields: not carried over by [copyWith].
  final CarsFeedback? feedback;
  final String? actionError;

  bool get hasAttributeFilters =>
      transmissionFilter != null || fuelFilter != null;

  int countFor(CarStatus? status) => status == null
      ? cars.length
      : cars.where((c) => c.status == status).length;

  /// Under review and submitted both wait on the admin.
  int get pendingCount =>
      countFor(CarStatus.underReview) + countFor(CarStatus.submitted);

  List<CarEntity> get filteredCars {
    final query = searchQuery.trim().toLowerCase();
    return cars.where((c) {
      if (statusFilter != null && c.status != statusFilter) return false;
      if (transmissionFilter != null && c.transmission != transmissionFilter) {
        return false;
      }
      if (fuelFilter != null && c.fuelType != fuelFilter) return false;
      if (query.isEmpty) return true;
      return c.name.toLowerCase().contains(query) ||
          c.location.toLowerCase().contains(query) ||
          c.referenceCode.toLowerCase().contains(query);
    }).toList();
  }

  CarEntity? carById(String id) {
    for (final car in cars) {
      if (car.id == id) return car;
    }
    return null;
  }

  CarsState copyWith({
    CarsStatus? status,
    List<CarEntity>? cars,
    String? searchQuery,
    CarStatus? Function()? statusFilter,
    CarTransmission? Function()? transmissionFilter,
    CarFuelType? Function()? fuelFilter,
    Set<String>? busyCarIds,
    String? Function()? errorMessage,
    CarsFeedback? feedback,
    String? actionError,
  }) {
    return CarsState(
      status: status ?? this.status,
      cars: cars ?? this.cars,
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilter: statusFilter != null ? statusFilter() : this.statusFilter,
      transmissionFilter: transmissionFilter != null
          ? transmissionFilter()
          : this.transmissionFilter,
      fuelFilter: fuelFilter != null ? fuelFilter() : this.fuelFilter,
      busyCarIds: busyCarIds ?? this.busyCarIds,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      feedback: feedback,
      actionError: actionError,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        cars,
        searchQuery,
        statusFilter,
        transmissionFilter,
        fuelFilter,
        busyCarIds,
        errorMessage,
        feedback,
        actionError,
      ];
}
