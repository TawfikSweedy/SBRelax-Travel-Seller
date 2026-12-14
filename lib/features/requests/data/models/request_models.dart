import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/hotel_booking_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';

// TODO(backend): confirm the request payload field names.

RequestStatus parseRequestStatus(String? value) =>
    switch (value?.toLowerCase().replaceAll(RegExp('[ _-]'), '')) {
      'contacted' || 'customercontacted' => RequestStatus.contacted,
      'underreview' || 'inreview' => RequestStatus.underReview,
      'confirmed' || 'approved' || 'accepted' => RequestStatus.confirmed,
      'rejected' || 'declined' => RequestStatus.rejected,
      'cancelled' || 'canceled' => RequestStatus.cancelled,
      'completed' || 'closed' => RequestStatus.completed,
      _ => RequestStatus.pending,
    };

DateTime? _date(Object? value) =>
    value == null ? null : DateTime.tryParse(value.toString())?.toLocal();

String? _url(Object? value) {
  final path = value?.toString() ?? '';
  if (path.isEmpty) return null;
  return path.startsWith('http') ? path : '${ApiEndpoints.imageBaseUrl}$path';
}

Map<String, dynamic> _map(Object? value) =>
    value is Map<String, dynamic> ? value : const <String, dynamic>{};

RequestCustomer _customer(Map<String, dynamic> json) {
  final c = _map(json['customer']);
  return RequestCustomer(
    name: c['name']?.toString() ?? '',
    phone: c['phone']?.toString() ?? '',
    email: c['email']?.toString() ?? '',
    nationality: c['nationality']?.toString(),
    age: (c['age'] as num?)?.toInt(),
  );
}

class HotelBookingRequestModel extends HotelBookingRequest {
  const HotelBookingRequestModel({
    required super.id,
    required super.reference,
    required super.status,
    required super.customer,
    required super.receivedAt,
    required super.startDate,
    required super.endDate,
    required super.totalUsd,
    required super.listingName,
    required super.listingLocation,
    required super.roomType,
    required super.pricePerNightUsd,
    super.listingImage,
    super.respondedAt,
    super.roomsCount,
    super.adults,
    super.children,
    super.taxesIncluded,
    super.specialRequests,
    super.contactedAt,
    super.completedAt,
  });

  factory HotelBookingRequestModel.fromJson(Map<String, dynamic> json) {
    final hotel = _map(json['hotel']);
    final now = DateTime.now();
    return HotelBookingRequestModel(
      id: json['id']?.toString() ?? '',
      reference: json['reference']?.toString() ?? '',
      status: parseRequestStatus(json['status']?.toString()),
      customer: _customer(json),
      receivedAt: _date(json['createdAt']) ?? now,
      startDate: _date(json['checkIn']) ?? now,
      endDate: _date(json['checkOut']) ?? now,
      totalUsd: (json['totalUsd'] as num?) ?? 0,
      listingName: hotel['name']?.toString() ?? '',
      listingLocation: hotel['location']?.toString() ?? '',
      listingImage: _url(hotel['imageUrl']),
      respondedAt: _date(json['respondedAt']),
      roomType: json['roomType']?.toString() ?? '',
      roomsCount: (json['roomsCount'] as num?)?.toInt() ?? 1,
      adults: (json['adults'] as num?)?.toInt() ?? 1,
      children: (json['children'] as num?)?.toInt() ?? 0,
      pricePerNightUsd: (json['pricePerNightUsd'] as num?) ?? 0,
      taxesIncluded: json['taxesIncluded'] as bool? ?? true,
      specialRequests: json['specialRequests']?.toString() ?? '',
      contactedAt: _date(json['contactedAt']),
      completedAt: _date(json['completedAt']),
    );
  }
}

class CarRentalRequestModel extends CarRentalRequest {
  const CarRentalRequestModel({
    required super.id,
    required super.reference,
    required super.status,
    required super.customer,
    required super.receivedAt,
    required super.startDate,
    required super.endDate,
    required super.totalUsd,
    required super.listingName,
    required super.listingLocation,
    required super.category,
    required super.specsSummary,
    required super.handover,
    required super.pickupLocation,
    required super.pricePerDayUsd,
    super.listingImage,
    super.respondedAt,
    super.withDriver,
    super.depositUsd,
    super.documents,
  });

  factory CarRentalRequestModel.fromJson(Map<String, dynamic> json) {
    final car = _map(json['car']);
    final now = DateTime.now();
    final docs = json['documents'] as List? ?? const <dynamic>[];
    return CarRentalRequestModel(
      id: json['id']?.toString() ?? '',
      reference: json['reference']?.toString() ?? '',
      status: parseRequestStatus(json['status']?.toString()),
      customer: _customer(json),
      receivedAt: _date(json['createdAt']) ?? now,
      startDate: _date(json['pickupAt']) ?? now,
      endDate: _date(json['dropoffAt']) ?? now,
      totalUsd: (json['totalUsd'] as num?) ?? 0,
      listingName: car['name']?.toString() ?? '',
      listingLocation: car['location']?.toString() ?? '',
      listingImage: _url(car['imageUrl']),
      respondedAt: _date(json['respondedAt']),
      category: car['category']?.toString() ?? '',
      specsSummary: car['specs']?.toString() ?? '',
      handover: switch (json['handover']?.toString()) {
        'airport' => CarHandover.airport,
        'delivery' => CarHandover.delivery,
        _ => CarHandover.branch,
      },
      pickupLocation: json['pickupLocation']?.toString() ?? '',
      withDriver: json['withDriver'] as bool? ?? false,
      pricePerDayUsd: (json['pricePerDayUsd'] as num?) ?? 0,
      depositUsd: json['depositUsd'] as num?,
      documents: <CustomerDocument>[
        for (final doc in docs.whereType<Map<String, dynamic>>())
          CustomerDocument(
            name: doc['name']?.toString() ?? '',
            url: _url(doc['url']) ?? '',
            sizeBytes: (doc['sizeBytes'] as num?)?.toInt() ?? 0,
            isVerified: doc['verified'] as bool? ?? false,
          ),
      ],
    );
  }
}
