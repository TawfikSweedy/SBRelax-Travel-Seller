import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/usecases/tourist_trips_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_state.dart';

class _GetInquiry extends Mock implements GetTourInquiryUseCase {}

class _GetPlace extends Mock implements GetTouristPlaceUseCase {}

const TourInquiryDetailsEntity _details = TourInquiryDetailsEntity(
  inquiry: TourInquiryEntity(
    id: 'ti-1',
    reference: 'TRIP-1',
    source: 'WEB',
    status: TourInquiryStatus.pending,
    customerName: 'Laura',
    customerPhone: '+44 1',
    customerEmail: 'l@mail.com',
    attractionName: 'Giza',
    country: 'Egypt',
    city: 'Giza',
    visitors: 1,
    addOns: <TourAddOnEntity>[],
    totalAmount: 12,
    currency: 'USD',
  ),
  travellers: <TravellerEntity>[],
);

void main() {
  blocTest<TourInquiryDetailsBloc, TourInquiryDetailsState>(
    'loads an inquiry',
    build: () {
      final get = _GetInquiry();
      when(() => get('ti-1')).thenAnswer(
        (_) async => const Success<TourInquiryDetailsEntity>(_details),
      );
      return TourInquiryDetailsBloc(getDetails: get);
    },
    act: (bloc) => bloc.add(const LoadTourInquiryDetails('ti-1')),
    expect: () => <TourInquiryDetailsState>[
      const TourInquiryDetailsState(status: TourInquiryDetailsStatus.loading),
      const TourInquiryDetailsState(
        status: TourInquiryDetailsStatus.loaded,
        details: _details,
      ),
    ],
  );

  blocTest<TouristPlaceDetailsBloc, TouristPlaceDetailsState>(
    'a missing place shows the error',
    build: () {
      final get = _GetPlace();
      when(() => get('x')).thenAnswer(
        (_) async => const Error(ServerFailure(message: 'Not found')),
      );
      return TouristPlaceDetailsBloc(getDetails: get);
    },
    act: (bloc) => bloc.add(const LoadTouristPlaceDetails('x')),
    skip: 1,
    expect: () => <TouristPlaceDetailsState>[
      const TouristPlaceDetailsState(
        status: TouristPlaceDetailsStatus.failure,
        errorMessage: 'Not found',
      ),
    ],
  );
}
