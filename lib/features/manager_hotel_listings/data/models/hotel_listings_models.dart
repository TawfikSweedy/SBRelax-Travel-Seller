import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

List<Map<String, dynamic>> _maps(dynamic value) => value is List
    ? value.whereType<Map<String, dynamic>>().toList()
    : const <Map<String, dynamic>>[];

List<String> _strings(dynamic value) =>
    value is List ? value.whereType<String>().toList() : const <String>[];

DateTime _date(dynamic value) =>
    DateTime.tryParse(value as String? ?? '') ??
    DateTime.fromMillisecondsSinceEpoch(0);

// --- Agent accounts ---------------------------------------------------------

AgentAccountStatus agentStatusFromJson(String? value) => switch (value) {
      'pending_review' => AgentAccountStatus.pendingReview,
      'active' || 'approved' => AgentAccountStatus.active,
      'suspended' => AgentAccountStatus.suspended,
      'rejected' => AgentAccountStatus.rejected,
      _ => AgentAccountStatus.pendingEmail,
    };

String agentDecisionToJson(AgentDecision decision) => switch (decision) {
      AgentDecision.approve => 'approve',
      AgentDecision.suspend => 'suspend',
      AgentDecision.returnUnderReview => 'under_review',
      AgentDecision.reject => 'reject',
    };

class AgentAccountModel extends AgentAccountEntity {
  const AgentAccountModel({
    required super.id,
    required super.name,
    required super.companyName,
    required super.email,
    required super.phone,
    required super.emailVerified,
    required super.registeredAt,
    required super.status,
    super.adminNotes,
  });

  factory AgentAccountModel.fromJson(Map<String, dynamic> json) =>
      AgentAccountModel(
        id: '${json['id'] ?? ''}',
        name: json['name'] as String? ?? '',
        companyName: json['company_name'] as String? ?? '',
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        emailVerified: json['email_verified'] as bool? ?? false,
        registeredAt: _date(json['registered_at']),
        status: agentStatusFromJson(json['status'] as String?),
        adminNotes: json['admin_notes'] as String? ?? '',
      );
}

class AgentAccountsOverviewModel extends AgentAccountsOverviewEntity {
  const AgentAccountsOverviewModel({
    required super.newApplications,
    required super.approvedActive,
    required super.rejected,
    required super.total,
    required List<AgentAccountModel> super.pendingAccounts,
  });

  factory AgentAccountsOverviewModel.fromJson(Map<String, dynamic> json) {
    final pending = _maps(json['pending_accounts'])
        .map(AgentAccountModel.fromJson)
        .toList();
    int count(String key, int fallback) =>
        (json[key] as num?)?.toInt() ?? fallback;
    return AgentAccountsOverviewModel(
      newApplications: count('new_applications', pending.length),
      approvedActive: count('approved_active', 0),
      rejected: count('rejected', 0),
      total: count('total', pending.length),
      pendingAccounts: pending,
    );
  }
}

// --- Hotel listings ---------------------------------------------------------

HotelListingStatus hotelStatusFromJson(String? value) => switch (value) {
      'under_review' => HotelListingStatus.underReview,
      'approved' => HotelListingStatus.approved,
      'rejected' => HotelListingStatus.rejected,
      'archived' => HotelListingStatus.archived,
      _ => HotelListingStatus.newSubmission,
    };

String hotelDecisionToJson(HotelDecision decision) => switch (decision) {
      HotelDecision.approvePublish => 'approve',
      HotelDecision.putUnderReview => 'under_review',
      HotelDecision.reject => 'reject',
    };

class HotelListingModel extends HotelListingEntity {
  const HotelListingModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.roomsCount,
    required super.primaryRoomType,
    required super.highlights,
    required super.city,
    required super.country,
    required super.ownerName,
    required super.ownerPhone,
    required super.dailyPrice,
    required super.currency,
    required super.submittedAt,
    required super.status,
    super.statusNote,
  });

  factory HotelListingModel.fromJson(Map<String, dynamic> json) =>
      HotelListingModel(
        id: '${json['id'] ?? ''}',
        name: json['name'] as String? ?? '',
        imageUrl: json['image_url'] as String? ?? '',
        roomsCount: (json['rooms_count'] as num?)?.toInt() ?? 0,
        primaryRoomType: json['primary_room_type'] as String? ?? '',
        highlights: _strings(json['highlights']),
        city: json['city'] as String? ?? '',
        country: json['country'] as String? ?? '',
        ownerName: json['owner_name'] as String? ?? '',
        ownerPhone: json['owner_phone'] as String? ?? '',
        dailyPrice: json['daily_price'] as num? ?? 0,
        currency: json['currency'] as String? ?? 'USD',
        submittedAt: _date(json['submitted_at']),
        status: hotelStatusFromJson(json['status'] as String?),
        statusNote: json['status_note'] as String?,
      );
}

class HotelListingsOverviewModel extends HotelListingsOverviewEntity {
  const HotelListingsOverviewModel({
    required super.total,
    required super.newSubmissions,
    required super.underReview,
    required super.approved,
    required super.rejected,
    required List<HotelListingModel> super.listings,
  });

  /// Counts the listings when the response leaves a count out.
  factory HotelListingsOverviewModel.fromListings(
    List<HotelListingModel> listings,
  ) {
    int count(HotelListingStatus s) =>
        listings.where((l) => l.status == s).length;
    return HotelListingsOverviewModel(
      total: listings.length,
      newSubmissions: count(HotelListingStatus.newSubmission),
      underReview: count(HotelListingStatus.underReview),
      approved: count(HotelListingStatus.approved),
      rejected: count(HotelListingStatus.rejected),
      listings: listings,
    );
  }

  factory HotelListingsOverviewModel.fromJson(Map<String, dynamic> json) {
    final counted = HotelListingsOverviewModel.fromListings(
      _maps(json['listings']).map(HotelListingModel.fromJson).toList(),
    );
    int count(String key, int fallback) =>
        (json[key] as num?)?.toInt() ?? fallback;
    return HotelListingsOverviewModel(
      total: count('total', counted.total),
      newSubmissions: count('new_submissions', counted.newSubmissions),
      underReview: count('under_review', counted.underReview),
      approved: count('approved', counted.approved),
      rejected: count('rejected', counted.rejected),
      listings: counted.listings.cast<HotelListingModel>(),
    );
  }
}

class HotelListingDetailsModel extends HotelListingDetailsEntity {
  const HotelListingDetailsModel({
    required super.id,
    required super.reference,
    required super.name,
    required super.status,
    required super.submittedAt,
    required super.images,
    required super.description,
    required super.address,
    required super.country,
    required super.totalRooms,
    required super.primaryRoomType,
    required super.roomTypes,
    required super.featuredFacilities,
    required super.facilities,
    required super.owner,
    required super.proposedPrice,
    required super.currency,
    super.latitude,
    super.longitude,
    super.adminNotes,
  });

  factory HotelListingDetailsModel.fromJson(Map<String, dynamic> json) {
    String text(Map<String, dynamic> map, String key) =>
        map[key] as String? ?? '';
    final owner = json['owner'] is Map<String, dynamic>
        ? json['owner'] as Map<String, dynamic>
        : const <String, dynamic>{};

    return HotelListingDetailsModel(
      id: '${json['id'] ?? ''}',
      reference: text(json, 'reference'),
      name: text(json, 'name'),
      status: hotelStatusFromJson(json['status'] as String?),
      submittedAt: _date(json['submitted_at']),
      images: _strings(json['images']),
      description: text(json, 'description'),
      address: text(json, 'address'),
      country: text(json, 'country'),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      totalRooms: (json['total_rooms'] as num?)?.toInt() ?? 0,
      primaryRoomType: text(json, 'primary_room_type'),
      roomTypes: <HotelRoomTypeEntity>[
        for (final r in _maps(json['room_types']))
          HotelRoomTypeEntity(
            name: text(r, 'name'),
            pricePerNight: r['price_per_night'] as num? ?? 0,
            maxGuests: (r['max_guests'] as num?)?.toInt() ?? 0,
            isPrimary: r['is_primary'] as bool? ?? false,
          ),
      ],
      featuredFacilities: _strings(json['featured_facilities']),
      facilities: _strings(json['facilities']),
      owner: HotelOwnerEntity(
        fullName: text(owner, 'full_name'),
        nationality: text(owner, 'nationality'),
        email: text(owner, 'email'),
        phone: text(owner, 'phone'),
        accountName: text(owner, 'account_name'),
        accountEmail: text(owner, 'account_email'),
      ),
      proposedPrice: json['proposed_price'] as num? ?? 0,
      currency: json['currency'] as String? ?? 'USD',
      adminNotes: text(json, 'admin_notes'),
    );
  }
}
