import 'package:equatable/equatable.dart';

/// Which tab a request belongs to.
enum RequestKind { hotel, car }

/// Where a booking / rental request stands.
///
/// Hotels use [contacted]; car rentals use [underReview].
enum RequestStatus {
  pending,
  contacted,
  underReview,
  confirmed,
  rejected,
  cancelled,
  completed,
}

extension RequestStatusX on RequestStatus {
  /// Still waiting for the seller to accept or reject.
  bool get isOpen =>
      this == RequestStatus.pending ||
      this == RequestStatus.contacted ||
      this == RequestStatus.underReview;
}

class RequestCustomer extends Equatable {
  const RequestCustomer({
    required this.name,
    required this.phone,
    this.email = '',
    this.nationality,
    this.age,
  });

  final String name;
  final String phone;
  final String email;
  final String? nationality;
  final int? age;

  /// "Ahmed Al-Harthy" → "AH".
  String get initials {
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    String head(String word) => String.fromCharCode(word.runes.first);
    final first = head(parts.first);
    final last = parts.length > 1 ? head(parts.last) : '';
    return (first + last).toUpperCase();
  }

  @override
  List<Object?> get props => <Object?>[name, phone, email, nationality, age];
}

/// What hotel booking and car rental requests have in common.
abstract class SellerRequest extends Equatable {
  const SellerRequest({
    required this.id,
    required this.reference,
    required this.status,
    required this.customer,
    required this.receivedAt,
    required this.startDate,
    required this.endDate,
    required this.totalUsd,
    required this.listingName,
    required this.listingLocation,
    this.listingImage,
    this.respondedAt,
  });

  final String id;

  /// "BK-20931" / "CR-10422".
  final String reference;
  final RequestStatus status;
  final RequestCustomer customer;
  final DateTime receivedAt;

  /// Check-in / pick-up and check-out / drop-off.
  final DateTime startDate;
  final DateTime endDate;
  final num totalUsd;

  /// The hotel or car asked for.
  final String listingName;
  final String listingLocation;
  final String? listingImage;

  /// When the seller accepted or rejected it.
  final DateTime? respondedAt;

  RequestKind get kind;

  /// Nights for a stay, days for a rental; at least 1.
  int get duration {
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day);
    final days = end.difference(start).inDays;
    return days < 1 ? 1 : days;
  }

  SellerRequest withStatus(RequestStatus status, {DateTime? at});

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        status,
        customer,
        receivedAt,
        startDate,
        endDate,
        totalUsd,
        listingName,
        listingLocation,
        listingImage,
        respondedAt,
      ];
}
