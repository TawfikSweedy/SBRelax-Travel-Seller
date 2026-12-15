import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/data/models/car_listings_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

void main() {
  test('statuses round-trip and unknown ones read as submitted', () {
    for (final status in CarListingStatus.values) {
      expect(carStatusFromJson(carStatusToJson(status)), status);
    }
    expect(carStatusToJson(CarListingStatus.underReview), 'under_review');
    expect(carStatusFromJson('weird'), CarListingStatus.submitted);
    expect(carStatusFromJson(null), CarListingStatus.submitted);
  });

  test('the list reads both data and data.listings', () {
    final card = <String, dynamic>{
      'id': 7,
      'reference': 'SBC-1',
      'title': 'Toyota Prado 2025',
      'agent_company': 'Blue Nile Rentals',
      'agent_email': 'info@bluenile.rw',
      'city': 'Kigali',
      'country': 'Rwanda',
      'daily_price': '90',
      'currency': 'USD',
      'submitted_at': '2026-12-09T11:20:00Z',
      'status': 'approved',
    };
    final fromList = carListingsFromJson(<dynamic>[card]);
    final fromMap = carListingsFromJson(<String, dynamic>{
      'listings': <dynamic>[card],
    });
    expect(fromList, fromMap);
    final car = fromList.single;
    expect(car.id, '7');
    expect(car.dailyPrice, 90);
    expect(car.status, CarListingStatus.approved);
    expect(car.submittedAt.toUtc(), DateTime.utc(2026, 12, 9, 11, 20));
    expect(carListingsFromJson(null), isEmpty);
  });

  test('details parse nested agent, documents and optional dates', () {
    final d = CarListingDetailsModel.fromJson(const <String, dynamic>{
      'id': 'c-1',
      'status': 'under_review',
      'images': <dynamic>['a.jpg', 3],
      'seats': 7,
      'doors': 5,
      'agent': <String, dynamic>{'company': 'Blue Nile', 'phone': '+250'},
      'weekly_discount_percent': 10,
      'deposit': 300,
      'registration_expiry': '2027-11-11',
      'documents': <dynamic>[
        <String, dynamic>{'name': 'INSURANCE', 'size_kb': 52.6},
      ],
      'features': <dynamic>['GPS'],
    });
    expect(d.status, CarListingStatus.underReview);
    expect(d.images, <String>['a.jpg']);
    expect(d.agent.company, 'Blue Nile');
    expect(d.agent.email, '');
    expect(d.documents.single.sizeKb, 53);
    expect(d.registrationExpiry, DateTime(2027, 11, 11));
    expect(d.insuranceExpiry, isNull);
    expect(d.currency, 'USD');
    expect(d.features, <String>['GPS']);
  });
}
