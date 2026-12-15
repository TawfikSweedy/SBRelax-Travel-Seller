import 'package:equatable/equatable.dart';

/// Where a car listing is in the publishing workflow. The admin picks one of
/// these directly as the decision.
enum CarListingStatus { submitted, underReview, approved, rejected, archived }

/// One car an agent submitted for publishing.
class CarListingEntity extends Equatable {
  const CarListingEntity({
    required this.id,
    required this.reference,
    required this.title,
    required this.imageUrl,
    required this.agentCompany,
    required this.agentEmail,
    required this.city,
    required this.country,
    required this.dailyPrice,
    required this.currency,
    required this.submittedAt,
    required this.status,
  });

  final String id;

  /// e.g. "SBC-4E17F8C08529".
  final String reference;

  /// e.g. "Toyota Prado 2025".
  final String title;
  final String imageUrl;
  final String agentCompany;
  final String agentEmail;
  final String city;
  final String country;
  final num dailyPrice;
  final String currency;
  final DateTime submittedAt;
  final CarListingStatus status;

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        title,
        imageUrl,
        agentCompany,
        agentEmail,
        city,
        country,
        dailyPrice,
        currency,
        submittedAt,
        status,
      ];
}

class CarAgentContactEntity extends Equatable {
  const CarAgentContactEntity({
    required this.company,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
  });

  final String company;
  final String name;
  final String email;
  final String phone;
  final String location;

  @override
  List<Object?> get props => <Object?>[company, name, email, phone, location];
}

/// A private verification file only admins can open.
class CarDocumentEntity extends Equatable {
  const CarDocumentEntity({required this.name, required this.sizeKb, this.url});

  final String name;
  final int sizeKb;
  final String? url;

  @override
  List<Object?> get props => <Object?>[name, sizeKb, url];
}

/// Everything the "Car Listings – Review" screen shows.
///
/// Free-text values (transmission, fuel, mileage, insurance type) are shown
/// as the API sends them.
class CarListingDetailsEntity extends Equatable {
  const CarListingDetailsEntity({
    required this.id,
    required this.reference,
    required this.title,
    required this.status,
    required this.images,
    required this.vin,
    required this.plate,
    required this.transmission,
    required this.drive,
    required this.seats,
    required this.doors,
    required this.fuel,
    required this.agent,
    required this.dailyPrice,
    required this.currency,
    required this.weeklyDiscountPercent,
    required this.monthlyDiscountPercent,
    required this.deposit,
    required this.mileage,
    required this.insuranceType,
    required this.insuranceCompany,
    required this.documents,
    required this.description,
    required this.features,
    this.registrationExpiry,
    this.insuranceExpiry,
    this.adminNotes = '',
  });

  final String id;
  final String reference;
  final String title;
  final CarListingStatus status;
  final List<String> images;
  final String vin;
  final String plate;
  final String transmission;
  final String drive;
  final int seats;
  final int doors;
  final String fuel;
  final CarAgentContactEntity agent;
  final num dailyPrice;
  final String currency;
  final num weeklyDiscountPercent;
  final num monthlyDiscountPercent;
  final num deposit;
  final String mileage;
  final DateTime? registrationExpiry;
  final String insuranceType;
  final String insuranceCompany;
  final DateTime? insuranceExpiry;
  final List<CarDocumentEntity> documents;
  final String description;
  final List<String> features;
  final String adminNotes;

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        title,
        status,
        images,
        vin,
        plate,
        transmission,
        drive,
        seats,
        doors,
        fuel,
        agent,
        dailyPrice,
        currency,
        weeklyDiscountPercent,
        monthlyDiscountPercent,
        deposit,
        mileage,
        registrationExpiry,
        insuranceType,
        insuranceCompany,
        insuranceExpiry,
        documents,
        description,
        features,
        adminNotes,
      ];
}
