import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';

abstract class TouristTripsRepository {
  Future<Result<TouristPlacesOverviewEntity>> getPlaces();

  Future<Result<TouristPlaceDetailsEntity>> getPlace(String id);

  Future<Result<void>> setPlaceActive(String id, {required bool isActive});

  Future<Result<void>> deletePlace(String id);

  Future<Result<List<TourInquiryEntity>>> getInquiries();

  Future<Result<TourInquiryDetailsEntity>> getInquiry(String id);

  Future<Result<void>> updateInquiryStatus(String id, TourInquiryStatus status);

  Future<Result<void>> deleteInquiry(String id);
}
