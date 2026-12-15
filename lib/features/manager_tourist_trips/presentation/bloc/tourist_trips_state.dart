import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';

enum TouristTripsLoadStatus { initial, loading, loaded, failure }

enum TouristTripsTab { places, inquiries }

enum PlaceFilter { all, active, featured, inactive }

class TouristTripsState extends Equatable {
  const TouristTripsState({
    this.status = TouristTripsLoadStatus.initial,
    this.places,
    this.inquiries,
    this.tab = TouristTripsTab.places,
    this.country,
    this.category,
    this.placeFilter = PlaceFilter.all,
    this.inquiryFilter,
    this.busyIds = const <String>{},
    this.errorMessage,
    this.actionError,
  });

  final TouristTripsLoadStatus status;
  final TouristPlacesOverviewEntity? places;
  final List<TourInquiryEntity>? inquiries;
  final TouristTripsTab tab;

  /// `null` shows every country.
  final String? country;

  /// `null` shows every category.
  final TouristPlaceCategory? category;
  final PlaceFilter placeFilter;

  /// `null` shows every status.
  final TourInquiryStatus? inquiryFilter;

  /// Places and inquiries whose change is in flight.
  final Set<String> busyIds;
  final String? errorMessage;

  /// Set once when a change fails, for a SnackBar.
  final String? actionError;

  List<TouristPlaceEntity> get visiblePlaces => <TouristPlaceEntity>[
        for (final place in places?.places ?? const <TouristPlaceEntity>[])
          if ((country == null || place.country == country) &&
              (category == null || place.category == category) &&
              switch (placeFilter) {
                PlaceFilter.all => true,
                PlaceFilter.active => place.isActive,
                PlaceFilter.featured => place.isFeatured,
                PlaceFilter.inactive => !place.isActive,
              })
            place,
      ];

  List<TourInquiryEntity> get visibleInquiries => <TourInquiryEntity>[
        for (final inquiry in inquiries ?? const <TourInquiryEntity>[])
          if (inquiryFilter == null || inquiry.status == inquiryFilter) inquiry,
      ];

  int inquiriesWith(TourInquiryStatus status) =>
      (inquiries ?? const <TourInquiryEntity>[])
          .where((i) => i.status == status)
          .length;

  TouristTripsState copyWith({
    TouristTripsLoadStatus? status,
    TouristPlacesOverviewEntity? places,
    List<TourInquiryEntity>? inquiries,
    TouristTripsTab? tab,
    String? Function()? country,
    TouristPlaceCategory? Function()? category,
    PlaceFilter? placeFilter,
    TourInquiryStatus? Function()? inquiryFilter,
    Set<String>? busyIds,
    String? Function()? errorMessage,
    String? Function()? actionError,
  }) =>
      TouristTripsState(
        status: status ?? this.status,
        places: places ?? this.places,
        inquiries: inquiries ?? this.inquiries,
        tab: tab ?? this.tab,
        country: country != null ? country() : this.country,
        category: category != null ? category() : this.category,
        placeFilter: placeFilter ?? this.placeFilter,
        inquiryFilter:
            inquiryFilter != null ? inquiryFilter() : this.inquiryFilter,
        busyIds: busyIds ?? this.busyIds,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
        actionError: actionError != null ? actionError() : this.actionError,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        places,
        inquiries,
        tab,
        country,
        category,
        placeFilter,
        inquiryFilter,
        busyIds,
        errorMessage,
        actionError,
      ];
}
