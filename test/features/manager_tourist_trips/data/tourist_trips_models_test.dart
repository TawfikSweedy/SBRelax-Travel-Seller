import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/data/models/tourist_trips_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';

void main() {
  test('categories and statuses accept the API spellings', () {
    expect(
      placeCategoryFromJson('Historical & Heritage'),
      TouristPlaceCategory.historical,
    );
    expect(placeCategoryFromJson('nature'), TouristPlaceCategory.nature);
    expect(
      placeCategoryFromJson('anything'),
      TouristPlaceCategory.mainAttraction,
    );
    expect(inquiryStatusFromJson('Canceled'), TourInquiryStatus.cancelled);
    expect(inquiryStatusFromJson(null), TourInquiryStatus.pending);
  });

  test('without a countries list, the places name their own', () {
    final o = TouristPlacesOverviewModel.fromJson(const <String, dynamic>{
      'places': <dynamic>[
        <String, dynamic>{'id': 1, 'country': 'Egypt', 'ticket_price': '0'},
        <String, dynamic>{
          'id': 2,
          'country': 'Egypt',
          'ticket_price': 12,
          'is_featured': 1,
        },
      ],
    });
    expect(o.countries, <String>['Egypt']);
    expect(o.placesIn('Egypt'), 2);
    expect(o.freeEntryCount, 1);
    expect(o.featuredCount, 1);
  });

  test('parses an inquiry with its travellers', () {
    final d = TourInquiryDetailsModel.fromJson(const <String, dynamic>{
      'id': 'ti-1',
      'reference': '#TRIP-1',
      'source': 'web',
      'status': 'confirmed',
      'customer': <String, dynamic>{'name': 'Laura', 'phone': '+44 1'},
      'departure_date': '2026-12-22T00:00:00Z',
      'visitors': 4,
      'add_ons': <dynamic>[
        <String, dynamic>{'name': 'Lunch', 'price': 15},
      ],
      'total_amount': 73,
      'travellers': <dynamic>[
        <String, dynamic>{
          'full_name': 'Emma',
          'type': 'child',
          'document_type': 'passport',
        },
      ],
    });
    expect(d.inquiry.reference, 'TRIP-1');
    expect(d.inquiry.source, 'WEB');
    expect(d.inquiry.status, TourInquiryStatus.confirmed);
    expect(d.inquiry.departureDate, DateTime(2026, 12, 22));
    expect(d.inquiry.addOns.single.price, 15);
    expect(d.inquiry.currency, 'USD');
    expect(d.travellers.single.type, TravellerType.child);
    expect(d.travellers.single.documentType, 'PASSPORT');
    expect(d.notes, isNull);
  });
}
