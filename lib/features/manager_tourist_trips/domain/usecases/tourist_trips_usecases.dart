import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/repositories/tourist_trips_repository.dart';

class GetTouristPlacesUseCase {
  const GetTouristPlacesUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<TouristPlacesOverviewEntity>> call() => repository.getPlaces();
}

class GetTouristPlaceUseCase {
  const GetTouristPlaceUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<TouristPlaceDetailsEntity>> call(String id) =>
      repository.getPlace(id);
}

class SetPlaceActiveUseCase {
  const SetPlaceActiveUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<void>> call(String id, {required bool isActive}) =>
      repository.setPlaceActive(id, isActive: isActive);
}

class DeletePlaceUseCase {
  const DeletePlaceUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<void>> call(String id) => repository.deletePlace(id);
}

class GetTourInquiriesUseCase {
  const GetTourInquiriesUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<List<TourInquiryEntity>>> call() => repository.getInquiries();
}

class GetTourInquiryUseCase {
  const GetTourInquiryUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<TourInquiryDetailsEntity>> call(String id) =>
      repository.getInquiry(id);
}

class UpdateInquiryStatusUseCase {
  const UpdateInquiryStatusUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<void>> call(String id, TourInquiryStatus status) =>
      repository.updateInquiryStatus(id, status);
}

class DeleteInquiryUseCase {
  const DeleteInquiryUseCase(this.repository);

  final TouristTripsRepository repository;

  Future<Result<void>> call(String id) => repository.deleteInquiry(id);
}
