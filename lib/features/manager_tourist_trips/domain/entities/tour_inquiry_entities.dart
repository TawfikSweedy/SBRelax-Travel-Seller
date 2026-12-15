import 'package:equatable/equatable.dart';

enum TourInquiryStatus { pending, confirmed, completed, cancelled }

enum TravellerType { adult, child, infant }

/// An extra service picked with the tour, e.g. "Buffet Lunch" for $15.
class TourAddOnEntity extends Equatable {
  const TourAddOnEntity({required this.name, required this.price});

  final String name;
  final num price;

  @override
  List<Object?> get props => <Object?>[name, price];
}

/// A tour booking request sent from the website or the app.
class TourInquiryEntity extends Equatable {
  const TourInquiryEntity({
    required this.id,
    required this.reference,
    required this.source,
    required this.status,
    required this.customerName,
    required this.customerPhone,
    required this.customerEmail,
    required this.attractionName,
    required this.country,
    required this.city,
    required this.visitors,
    required this.addOns,
    required this.totalAmount,
    required this.currency,
    this.submittedAt,
    this.departureDate,
  });

  final String id;

  /// e.g. "TRIP-FSQIXTJBH6", shown with a leading "#".
  final String reference;

  /// e.g. "WEB" or "MOBILE".
  final String source;
  final DateTime? submittedAt;
  final TourInquiryStatus status;
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final String attractionName;
  final String country;
  final String city;
  final DateTime? departureDate;
  final int visitors;
  final List<TourAddOnEntity> addOns;
  final num totalAmount;
  final String currency;

  TourInquiryEntity copyWith({TourInquiryStatus? status}) => TourInquiryEntity(
        id: id,
        reference: reference,
        source: source,
        submittedAt: submittedAt,
        status: status ?? this.status,
        customerName: customerName,
        customerPhone: customerPhone,
        customerEmail: customerEmail,
        attractionName: attractionName,
        country: country,
        city: city,
        departureDate: departureDate,
        visitors: visitors,
        addOns: addOns,
        totalAmount: totalAmount,
        currency: currency,
      );

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        source,
        submittedAt,
        status,
        customerName,
        customerPhone,
        customerEmail,
        attractionName,
        country,
        city,
        departureDate,
        visitors,
        addOns,
        totalAmount,
        currency,
      ];
}

class TravellerEntity extends Equatable {
  const TravellerEntity({
    required this.fullName,
    required this.type,
    required this.documentType,
    this.identityUrl,
  });

  final String fullName;
  final TravellerType type;

  /// e.g. "PASSPORT".
  final String documentType;

  /// A protected link to the identity document, when uploaded.
  final String? identityUrl;

  @override
  List<Object?> get props =>
      <Object?>[fullName, type, documentType, identityUrl];
}

class TourInquiryDetailsEntity extends Equatable {
  const TourInquiryDetailsEntity({
    required this.inquiry,
    required this.travellers,
    this.notes,
  });

  final TourInquiryEntity inquiry;
  final List<TravellerEntity> travellers;
  final String? notes;

  @override
  List<Object?> get props => <Object?>[inquiry, travellers, notes];
}
