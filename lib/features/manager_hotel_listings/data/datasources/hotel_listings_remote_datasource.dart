import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/data/models/hotel_listings_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

abstract class HotelListingsRemoteDataSource {
  Future<AgentAccountsOverviewModel> getAgentAccounts();

  Future<AgentAccountModel> getAgentAccount(String id);

  Future<void> applyAgentDecision({
    required String id,
    required AgentDecision decision,
    required String notes,
  });

  Future<HotelListingsOverviewModel> getHotelListings();

  Future<HotelListingDetailsModel> getHotelListing(String id);

  Future<void> applyHotelDecision({
    required String id,
    required HotelDecision decision,
    required String notes,
  });
}

class HotelListingsRemoteDataSourceImpl
    implements HotelListingsRemoteDataSource {
  HotelListingsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the hotel listings APIs are
  // ready.
  final _DummyHotelListings _dummy = _DummyHotelListings();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  Map<String, dynamic> _data(dynamic body) {
    final data = body is Map<String, dynamic> ? body['data'] : null;
    return data is Map<String, dynamic> ? data : const <String, dynamic>{};
  }

  @override
  Future<AgentAccountsOverviewModel> getAgentAccounts() async {
    if (await _isDummy()) return _dummy.agentsOverview();
    final response = await dioClient.get(ApiEndpoints.managerAgentAccounts);
    return AgentAccountsOverviewModel.fromJson(_data(response.data));
  }

  @override
  Future<AgentAccountModel> getAgentAccount(String id) async {
    if (await _isDummy()) return _dummy.agent(id);
    final response = await dioClient.get(ApiEndpoints.managerAgentAccount(id));
    return AgentAccountModel.fromJson(_data(response.data));
  }

  @override
  Future<void> applyAgentDecision({
    required String id,
    required AgentDecision decision,
    required String notes,
  }) async {
    if (await _isDummy()) return _dummy.applyAgentDecision(id, decision, notes);
    await dioClient.post(
      ApiEndpoints.managerAgentAccountDecision(id),
      data: <String, dynamic>{
        'decision': agentDecisionToJson(decision),
        'notes': notes,
      },
    );
  }

  @override
  Future<HotelListingsOverviewModel> getHotelListings() async {
    if (await _isDummy()) return _dummy.hotelsOverview();
    final response = await dioClient.get(ApiEndpoints.managerHotelListings);
    return HotelListingsOverviewModel.fromJson(_data(response.data));
  }

  @override
  Future<HotelListingDetailsModel> getHotelListing(String id) async {
    if (await _isDummy()) return _dummy.hotelDetails(id);
    final response = await dioClient.get(ApiEndpoints.managerHotelListing(id));
    return HotelListingDetailsModel.fromJson(_data(response.data));
  }

  @override
  Future<void> applyHotelDecision({
    required String id,
    required HotelDecision decision,
    required String notes,
  }) async {
    if (await _isDummy()) return _dummy.applyHotelDecision(id, decision, notes);
    await dioClient.post(
      ApiEndpoints.managerHotelListingDecision(id),
      data: <String, dynamic>{
        'decision': hotelDecisionToJson(decision),
        'notes': notes,
      },
    );
  }
}

/// In-memory accounts and hotels so decisions show up until restart.
class _DummyHotelListings {
  final Map<String, AgentAccountModel> _agents = <String, AgentAccountModel>{
    for (final a in <AgentAccountModel>[
      AgentAccountModel(
        id: '7c1e2a90-4b3d-4f6e-9a12-5d8e0b3c7f41',
        name: 'Joseph Mrema',
        companyName: 'SAFARI LINE TOURS',
        email: 'info@safariline.co.tz',
        phone: '+255712000333',
        emailVerified: false,
        registeredAt: DateTime(2026, 12, 10, 19, 5),
        status: AgentAccountStatus.pendingEmail,
      ),
      AgentAccountModel(
        id: 'b52f8e14-90c6-4d3a-8f27-1e6a4c9d0b73',
        name: 'Neema Kato',
        companyName: 'KILIMA TRAVEL',
        email: 'neema@kilimatravel.co.tz',
        phone: '+255700444555',
        emailVerified: false,
        registeredAt: DateTime(2026, 12, 8, 16, 35),
        status: AgentAccountStatus.pendingEmail,
      ),
      AgentAccountModel(
        id: 'e1d0a7c3-5b2f-4e98-a6c1-3f7b9d2e8a40',
        name: 'Yousef Hassan',
        companyName: 'HHUNTERS',
        email: 'yousef@hhunters.ai',
        phone: '+968 9123 4567',
        emailVerified: true,
        registeredAt: DateTime(2026, 9, 2, 10, 12),
        status: AgentAccountStatus.active,
      ),
      AgentAccountModel(
        id: '4a9c2e6b-7d13-4f50-b8e2-6c1d5a3f9e07',
        name: 'Amina Juma',
        companyName: 'ZANZI STAYS',
        email: 'amina@zanzistays.co.tz',
        phone: '+255754321987',
        emailVerified: true,
        registeredAt: DateTime(2026, 8, 19, 14, 40),
        status: AgentAccountStatus.active,
      ),
      AgentAccountModel(
        id: '9f3b7d1e-2c84-4a6f-95d0-8e4c2b7a1f36',
        name: 'David Mushi',
        companyName: 'KIGALI HOSPITALITY',
        email: 'david@kigalihospitality.rw',
        phone: '+250788222333',
        emailVerified: true,
        registeredAt: DateTime(2026, 7, 5, 9, 25),
        status: AgentAccountStatus.active,
      ),
    ])
      a.id: a,
  };

  final Map<String, HotelListingModel> _hotels = <String, HotelListingModel>{
    for (final h in <HotelListingModel>[
      HotelListingModel(
        id: 'h-1',
        name: 'Soneva Jani Resort',
        imageUrl: AssetPaths.hotelSample1,
        roomsCount: 20,
        primaryRoomType: '1 King Bed',
        highlights: const <String>['Beach', 'Pool'],
        city: 'Muscat',
        country: 'Oman',
        ownerName: 'Yousef Hassan',
        ownerPhone: '+968 9123 4567',
        dailyPrice: 320,
        currency: 'USD',
        submittedAt: DateTime(2026, 12, 8, 1, 40),
        status: HotelListingStatus.newSubmission,
      ),
      HotelListingModel(
        id: 'h-2',
        name: 'Kigali Hills Hotel',
        imageUrl: AssetPaths.hotelSample2,
        roomsCount: 12,
        primaryRoomType: '2 Single Beds',
        highlights: const <String>['Pool'],
        city: 'Kigali',
        country: 'Rwanda',
        ownerName: 'Neema Kato',
        ownerPhone: '+250 788 222 333',
        dailyPrice: 110,
        currency: 'USD',
        submittedAt: DateTime(2026, 12, 6, 16, 50),
        status: HotelListingStatus.approved,
      ),
      HotelListingModel(
        id: 'h-3',
        name: 'Blue Lagoon Suites',
        imageUrl: AssetPaths.hotelSample1,
        roomsCount: 8,
        primaryRoomType: '1 King Bed',
        highlights: const <String>['Beach'],
        city: 'Zanzibar',
        country: 'Tanzania',
        ownerName: 'Yousef Hassan',
        ownerPhone: '+968 9123 4567',
        dailyPrice: 100,
        currency: 'USD',
        submittedAt: DateTime(2026, 10, 6, 22, 16),
        status: HotelListingStatus.archived,
        statusNote: 'Archived due to missing media',
      ),
      HotelListingModel(
        id: 'h-4',
        name: 'Serengeti View Lodge',
        imageUrl: AssetPaths.hotelSample3,
        roomsCount: 16,
        primaryRoomType: 'Executive Suite',
        highlights: const <String>['Spa'],
        city: 'Arusha',
        country: 'Tanzania',
        ownerName: 'Amina Juma',
        ownerPhone: '+255 754 321 987',
        dailyPrice: 240,
        currency: 'USD',
        submittedAt: DateTime(2026, 11, 30, 11, 5),
        status: HotelListingStatus.underReview,
      ),
      HotelListingModel(
        id: 'h-5',
        name: 'Stone Town Inn',
        imageUrl: AssetPaths.hotelSample2,
        roomsCount: 6,
        primaryRoomType: '2 Single Beds',
        highlights: const <String>['Breakfast'],
        city: 'Zanzibar',
        country: 'Tanzania',
        ownerName: 'Amina Juma',
        ownerPhone: '+255 754 321 987',
        dailyPrice: 75,
        currency: 'USD',
        submittedAt: DateTime(2026, 11, 14, 8, 30),
        status: HotelListingStatus.rejected,
      ),
      HotelListingModel(
        id: 'h-6',
        name: 'Lake Kivu Retreat',
        imageUrl: AssetPaths.hotelSample3,
        roomsCount: 10,
        primaryRoomType: '1 King Bed',
        highlights: const <String>['Lake', 'Spa'],
        city: 'Gisenyi',
        country: 'Rwanda',
        ownerName: 'David Mushi',
        ownerPhone: '+250 788 222 333',
        dailyPrice: 180,
        currency: 'USD',
        submittedAt: DateTime(2026, 11, 2, 13, 45),
        status: HotelListingStatus.approved,
      ),
      HotelListingModel(
        id: 'h-7',
        name: 'Al Bustan Palace Suites',
        imageUrl: AssetPaths.hotelSample1,
        roomsCount: 30,
        primaryRoomType: 'Executive Suite',
        highlights: const <String>['Beach', 'Pool', 'Spa'],
        city: 'Muscat',
        country: 'Oman',
        ownerName: 'Yousef Hassan',
        ownerPhone: '+968 9123 4567',
        dailyPrice: 450,
        currency: 'USD',
        submittedAt: DateTime(2026, 10, 21, 18, 10),
        status: HotelListingStatus.approved,
      ),
    ])
      h.id: h,
  };

  final Map<String, String> _hotelNotes = <String, String>{};

  AgentAccountModel _agent(String id) =>
      _agents[id] ??
      (throw const ServerException(message: 'Account not found.'));

  HotelListingModel _hotel(String id) =>
      _hotels[id] ??
      (throw const ServerException(message: 'Hotel listing not found.'));

  AgentAccountsOverviewModel agentsOverview() {
    final all = _agents.values.toList();
    int count(AgentAccountStatus s) => all.where((a) => a.status == s).length;
    final pending = all.where((a) => a.isAwaitingReview).toList();
    return AgentAccountsOverviewModel(
      newApplications: pending.length,
      approvedActive: count(AgentAccountStatus.active),
      rejected: count(AgentAccountStatus.rejected),
      total: all.length,
      pendingAccounts: pending,
    );
  }

  AgentAccountModel agent(String id) => _agent(id);

  void applyAgentDecision(String id, AgentDecision decision, String notes) {
    final a = _agent(id);
    _agents[id] = AgentAccountModel(
      id: a.id,
      name: a.name,
      companyName: a.companyName,
      email: a.email,
      phone: a.phone,
      emailVerified: a.emailVerified,
      registeredAt: a.registeredAt,
      status: switch (decision) {
        AgentDecision.approve => AgentAccountStatus.active,
        AgentDecision.suspend => AgentAccountStatus.suspended,
        AgentDecision.reject => AgentAccountStatus.rejected,
        AgentDecision.returnUnderReview => a.emailVerified
            ? AgentAccountStatus.pendingReview
            : AgentAccountStatus.pendingEmail,
      },
      adminNotes: notes,
    );
  }

  HotelListingsOverviewModel hotelsOverview() =>
      HotelListingsOverviewModel.fromListings(_hotels.values.toList());

  HotelListingDetailsModel hotelDetails(String id) {
    final h = _hotel(id);
    final isSoneva = id == 'h-1';
    final ownerEmail =
        '${h.ownerName.split(' ').first.toLowerCase()}@hhunters.ai';

    return HotelListingDetailsModel(
      id: h.id,
      reference: isSoneva
          ? 'SBH-05E3F86A9588F3FE'
          : 'SBH-${h.id.toUpperCase().replaceAll('-', '')}7A21C0',
      name: h.name,
      status: h.status,
      submittedAt: h.submittedAt,
      images: List<String>.generate(
        7,
        (i) => const <String>[
          AssetPaths.hotelSample1,
          AssetPaths.hotelSample2,
          AssetPaths.hotelSample3,
        ][i % 3],
      ),
      description: isSoneva
          ? 'Overwater villas with private pools, a quiet beach and a spa, '
              '20 minutes from Muscat airport.'
          : 'A comfortable stay in ${h.city} with friendly service and easy '
              'access to the city.',
      address: isSoneva ? 'Al Bustan, Muscat, Oman' : '${h.city}, ${h.country}',
      country: h.country,
      latitude: isSoneva ? 23.564120 : null,
      longitude: isSoneva ? 58.608310 : null,
      totalRooms: h.roomsCount,
      primaryRoomType: h.primaryRoomType,
      roomTypes: <HotelRoomTypeEntity>[
        HotelRoomTypeEntity(
          name: h.primaryRoomType,
          pricePerNight: h.dailyPrice,
          maxGuests: 2,
          isPrimary: true,
        ),
        if (isSoneva) ...const <HotelRoomTypeEntity>[
          HotelRoomTypeEntity(
            name: '2 Single Beds',
            pricePerNight: 300,
            maxGuests: 2,
          ),
          HotelRoomTypeEntity(
            name: 'Executive Suite',
            pricePerNight: 450,
            maxGuests: 3,
          ),
        ],
      ],
      featuredFacilities: isSoneva
          ? const <String>['Private Pool', 'Beachfront']
          : h.highlights,
      facilities: isSoneva
          ? const <String>[
              'Bar & Drinks', 'Free Wi-Fi', 'Air Conditioning', //
              'Smoking Rooms', 'Tennis court', 'Parking', 'Games room',
              'Heated pool', 'Cafe', 'Special diet menus', 'Buffet',
              'Restaurant', 'Baby cots', 'Evening entertainment',
              '24-hour front desk', 'CCTV in common areas', 'Minibar',
              'Nightclub', 'Room service', 'Accessible rooms',
              'Business centre', 'Golf course', 'Children playground',
              'Concierge service', 'Laundry service',
              'Water sports facilities', 'Private balcony', 'Kids club',
              'Live music', 'Breakfast', 'Butler service', 'Bar',
              'Wheelchair accessible', 'Banquet hall',
              'Private check-in and check-out', '24-hour security',
              'Daily housekeeping', 'Babysitting service', 'Elevator',
              'Helipad',
            ]
          : const <String>['Free Wi-Fi', 'Air Conditioning', 'Parking'],
      owner: HotelOwnerEntity(
        fullName: h.ownerName,
        nationality: h.country,
        email: ownerEmail,
        phone: h.ownerPhone,
        accountName: h.ownerName,
        accountEmail: ownerEmail,
      ),
      proposedPrice: h.dailyPrice,
      currency: h.currency,
      adminNotes: _hotelNotes[id] ?? '',
    );
  }

  void applyHotelDecision(String id, HotelDecision decision, String notes) {
    final h = _hotel(id);
    _hotelNotes[id] = notes;
    _hotels[id] = HotelListingModel(
      id: h.id,
      name: h.name,
      imageUrl: h.imageUrl,
      roomsCount: h.roomsCount,
      primaryRoomType: h.primaryRoomType,
      highlights: h.highlights,
      city: h.city,
      country: h.country,
      ownerName: h.ownerName,
      ownerPhone: h.ownerPhone,
      dailyPrice: h.dailyPrice,
      currency: h.currency,
      submittedAt: h.submittedAt,
      status: switch (decision) {
        HotelDecision.approvePublish => HotelListingStatus.approved,
        HotelDecision.putUnderReview => HotelListingStatus.underReview,
        HotelDecision.reject => HotelListingStatus.rejected,
      },
    );
  }
}
