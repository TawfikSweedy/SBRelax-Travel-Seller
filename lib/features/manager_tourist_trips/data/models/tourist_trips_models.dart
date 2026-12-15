import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';

List<Map<String, dynamic>> _maps(dynamic value) => value is List
    ? value.whereType<Map<String, dynamic>>().toList()
    : const <Map<String, dynamic>>[];

Map<String, dynamic> _map(dynamic value) =>
    value is Map<String, dynamic> ? value : const <String, dynamic>{};

String _string(dynamic value) => value == null ? '' : '$value'.trim();

String? _stringOrNull(dynamic value) {
  final text = _string(value);
  return text.isEmpty ? null : text;
}

num _num(dynamic value) => value is num ? value : num.tryParse('$value') ?? 0;

double? _doubleOrNull(dynamic value) => value is num
    ? value.toDouble()
    : value is String
        ? double.tryParse(value)
        : null;

bool _bool(dynamic value) => value is bool
    ? value
    : value is num
        ? value != 0
        : '$value' == 'true';

DateTime? _dateOrNull(dynamic value) =>
    value is String ? DateTime.tryParse(value)?.toLocal() : null;

/// Calendar days ("2026-12-22") stay as they are, without a time-zone shift.
DateTime? _dayOrNull(dynamic value) {
  if (value is! String || value.length < 10) return null;
  final day = DateTime.tryParse(value.substring(0, 10));
  return day == null ? null : DateTime(day.year, day.month, day.day);
}

TouristPlaceCategory placeCategoryFromJson(String? value) =>
    switch (value?.toLowerCase().replaceAll(RegExp('[^a-z]'), '')) {
      'historical' ||
      'historicalheritage' ||
      'heritage' =>
        TouristPlaceCategory.historical,
      'nature' ||
      'naturelandscape' ||
      'landscape' =>
        TouristPlaceCategory.nature,
      _ => TouristPlaceCategory.mainAttraction,
    };

String placeCategoryToJson(TouristPlaceCategory category) => switch (category) {
      TouristPlaceCategory.mainAttraction => 'main_attraction',
      TouristPlaceCategory.historical => 'historical',
      TouristPlaceCategory.nature => 'nature',
    };

TourInquiryStatus inquiryStatusFromJson(String? value) =>
    switch (value?.toLowerCase()) {
      'confirmed' => TourInquiryStatus.confirmed,
      'completed' => TourInquiryStatus.completed,
      'cancelled' || 'canceled' => TourInquiryStatus.cancelled,
      _ => TourInquiryStatus.pending,
    };

String inquiryStatusToJson(TourInquiryStatus status) => status.name;

TravellerType travellerTypeFromJson(String? value) =>
    switch (value?.toLowerCase()) {
      'child' => TravellerType.child,
      'infant' => TravellerType.infant,
      _ => TravellerType.adult,
    };

class TouristPlaceModel extends TouristPlaceEntity {
  const TouristPlaceModel({
    required super.id,
    required super.name,
    required super.country,
    required super.city,
    required super.category,
    required super.ticketPrice,
    required super.currency,
    required super.visitingHours,
    required super.duration,
    required super.isActive,
    required super.isFeatured,
    required super.imageUrl,
    super.localName,
  });

  factory TouristPlaceModel.fromJson(Map<String, dynamic> json) =>
      TouristPlaceModel(
        id: _string(json['id']),
        name: _string(json['name']),
        localName: _stringOrNull(json['local_name'] ?? json['name_ar']),
        country: _string(json['country']),
        city: _string(json['city']),
        category: placeCategoryFromJson(_stringOrNull(json['category'])),
        ticketPrice: _num(json['ticket_price']),
        currency: _stringOrNull(json['currency']) ?? 'USD',
        visitingHours: _string(json['visiting_hours']),
        duration: _string(json['duration']),
        isActive: _bool(json['is_active']),
        isFeatured: _bool(json['is_featured']),
        imageUrl: _string(json['image_url']),
      );
}

class TouristPlacesOverviewModel extends TouristPlacesOverviewEntity {
  const TouristPlacesOverviewModel({
    required super.places,
    required super.countries,
  });

  /// Without a `countries` list, the places' own countries are used.
  factory TouristPlacesOverviewModel.fromJson(Map<String, dynamic> json) {
    final places =
        _maps(json['places']).map(TouristPlaceModel.fromJson).toList();
    final countries = json['countries'] is List
        ? (json['countries'] as List)
            .map((c) => c is Map ? _string(c['name']) : _string(c))
            .where((c) => c.isNotEmpty)
            .toList()
        : <String>{for (final p in places) p.country}.toList();
    return TouristPlacesOverviewModel(places: places, countries: countries);
  }
}

class TouristPlaceDetailsModel extends TouristPlaceDetailsEntity {
  const TouristPlaceDetailsModel({
    required super.place,
    required super.description,
    required super.address,
    required super.bestTimeToVisit,
    required super.amenities,
    super.rating,
    super.reviewsCount,
    super.latitude,
    super.longitude,
  });

  factory TouristPlaceDetailsModel.fromJson(Map<String, dynamic> json) {
    final location = _map(json['location']);
    return TouristPlaceDetailsModel(
      place: TouristPlaceModel.fromJson(json),
      description: _string(json['description']),
      address: _string(json['address'] ?? location['address']),
      bestTimeToVisit: _string(json['best_time_to_visit']),
      amenities: (json['amenities'] is List
              ? json['amenities'] as List
              : const <dynamic>[])
          .map(_string)
          .where((a) => a.isNotEmpty)
          .toList(),
      rating: _doubleOrNull(json['rating']),
      reviewsCount: _num(json['reviews_count']).toInt(),
      latitude: _doubleOrNull(json['latitude'] ?? location['latitude']),
      longitude: _doubleOrNull(json['longitude'] ?? location['longitude']),
    );
  }
}

class TourInquiryModel extends TourInquiryEntity {
  const TourInquiryModel({
    required super.id,
    required super.reference,
    required super.source,
    required super.status,
    required super.customerName,
    required super.customerPhone,
    required super.customerEmail,
    required super.attractionName,
    required super.country,
    required super.city,
    required super.visitors,
    required super.addOns,
    required super.totalAmount,
    required super.currency,
    super.submittedAt,
    super.departureDate,
  });

  factory TourInquiryModel.fromJson(Map<String, dynamic> json) {
    final customer = _map(json['customer']);
    return TourInquiryModel(
      id: _string(json['id']),
      reference: _string(json['reference']).replaceFirst(RegExp('^#'), ''),
      source: _string(json['source']).toUpperCase(),
      submittedAt: _dateOrNull(json['submitted_at'] ?? json['created_at']),
      status: inquiryStatusFromJson(_stringOrNull(json['status'])),
      customerName: _string(customer['name'] ?? json['customer_name']),
      customerPhone: _string(customer['phone'] ?? json['customer_phone']),
      customerEmail: _string(customer['email'] ?? json['customer_email']),
      attractionName: _string(json['attraction_name']),
      country: _string(json['country']),
      city: _string(json['city']),
      departureDate: _dayOrNull(json['departure_date']),
      visitors: _num(json['visitors']).toInt(),
      addOns: _maps(json['add_ons'])
          .map(
            (a) => TourAddOnEntity(
              name: _string(a['name']),
              price: _num(a['price']),
            ),
          )
          .toList(),
      totalAmount: _num(json['total_amount']),
      currency: _stringOrNull(json['currency']) ?? 'USD',
    );
  }
}

class TourInquiryDetailsModel extends TourInquiryDetailsEntity {
  const TourInquiryDetailsModel({
    required super.inquiry,
    required super.travellers,
    super.notes,
  });

  factory TourInquiryDetailsModel.fromJson(Map<String, dynamic> json) =>
      TourInquiryDetailsModel(
        inquiry: TourInquiryModel.fromJson(json),
        travellers: _maps(json['travellers'])
            .map(
              (t) => TravellerEntity(
                fullName: _string(t['full_name'] ?? t['name']),
                type: travellerTypeFromJson(_stringOrNull(t['type'])),
                documentType: _string(t['document_type']).toUpperCase(),
                identityUrl: _stringOrNull(t['identity_url']),
              ),
            )
            .toList(),
        notes: _stringOrNull(json['notes']),
      );
}

/// Accepts a bare list or `{inquiries: [...]}`.
List<TourInquiryModel> tourInquiriesFromJson(dynamic data) {
  final list = data is Map<String, dynamic> ? data['inquiries'] : data;
  return _maps(list).map(TourInquiryModel.fromJson).toList();
}
