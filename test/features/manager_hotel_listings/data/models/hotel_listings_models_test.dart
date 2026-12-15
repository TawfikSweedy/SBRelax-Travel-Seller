import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/data/models/hotel_listings_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

void main() {
  test('agents overview parses counts and pending accounts', () {
    final o = AgentAccountsOverviewModel.fromJson(const <String, dynamic>{
      'approved_active': 3,
      'rejected': 0,
      'total': 5,
      'pending_accounts': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'ag-1',
          'name': 'Joseph Mrema',
          'company_name': 'SAFARI LINE TOURS',
          'email': 'info@safariline.co.tz',
          'phone': '+255712000333',
          'email_verified': false,
          'registered_at': '2026-12-10T19:05:00',
          'status': 'pending_email',
        },
      ],
    });

    expect(o.newApplications, 1, reason: 'falls back to the list length');
    expect(o.approvedActive, 3);
    expect(o.total, 5);
    final a = o.pendingAccounts.single;
    expect(a.status, AgentAccountStatus.pendingEmail);
    expect(a.emailVerified, isFalse);
    expect(a.registeredAt, DateTime(2026, 12, 10, 19, 5));
  });

  test('unknown statuses fall back to the waiting ones', () {
    expect(agentStatusFromJson('weird'), AgentAccountStatus.pendingEmail);
    expect(hotelStatusFromJson(null), HotelListingStatus.newSubmission);
    expect(agentStatusFromJson('approved'), AgentAccountStatus.active);
  });

  test('decisions serialize for the API', () {
    expect(
      agentDecisionToJson(AgentDecision.returnUnderReview),
      'under_review',
    );
    expect(hotelDecisionToJson(HotelDecision.approvePublish), 'approve');
  });

  test('hotels overview counts statuses when the response has no counts', () {
    final o = HotelListingsOverviewModel.fromJson(const <String, dynamic>{
      'listings': <Map<String, dynamic>>[
        <String, dynamic>{'id': 1, 'status': 'new', 'daily_price': 320},
        <String, dynamic>{'id': 2, 'status': 'approved'},
        <String, dynamic>{'id': 3, 'status': 'archived', 'status_note': 'x'},
      ],
    });

    expect(o.total, 3);
    expect(o.newSubmissions, 1);
    expect(o.approved, 1);
    expect(o.rejected, 0);
    expect(o.listings.first.id, '1');
    expect(o.listings.last.statusNote, 'x');
  });

  test('hotel details parse rooms, facilities and owner', () {
    final d = HotelListingDetailsModel.fromJson(const <String, dynamic>{
      'id': 'h-1',
      'status': 'under_review',
      'latitude': 23.56412,
      'room_types': <Map<String, dynamic>>[
        <String, dynamic>{
          'name': '1 King Bed',
          'price_per_night': 320,
          'max_guests': 2,
          'is_primary': true,
        },
      ],
      'featured_facilities': <String>['Private Pool'],
      'facilities': <Object>['Bar', 3],
      'owner': <String, dynamic>{'full_name': 'Yousef Hassan'},
    });

    expect(d.status, HotelListingStatus.underReview);
    expect(d.latitude, 23.56412);
    expect(d.longitude, isNull);
    expect(d.roomTypes.single.isPrimary, isTrue);
    expect(d.facilities, <String>['Bar']);
    expect(d.owner.fullName, 'Yousef Hassan');
    expect(d.currency, 'USD');
  });
}
