import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

List<Map<String, dynamic>> _maps(dynamic value) => value is List
    ? value.whereType<Map<String, dynamic>>().toList()
    : const <Map<String, dynamic>>[];

List<String> _strings(dynamic value) =>
    value is List ? value.whereType<String>().toList() : const <String>[];

DateTime? _dateOrNull(dynamic value) =>
    value is String ? DateTime.tryParse(value) : null;

DateTime _date(dynamic value) =>
    _dateOrNull(value) ?? DateTime.fromMillisecondsSinceEpoch(0);

String _string(dynamic value) => value == null ? '' : '$value';

num _num(dynamic value) => value is num ? value : num.tryParse('$value') ?? 0;

CarListingStatus carStatusFromJson(String? value) => switch (value) {
      'under_review' => CarListingStatus.underReview,
      'approved' => CarListingStatus.approved,
      'rejected' => CarListingStatus.rejected,
      'archived' => CarListingStatus.archived,
      _ => CarListingStatus.submitted,
    };

String carStatusToJson(CarListingStatus status) => switch (status) {
      CarListingStatus.submitted => 'submitted',
      CarListingStatus.underReview => 'under_review',
      CarListingStatus.approved => 'approved',
      CarListingStatus.rejected => 'rejected',
      CarListingStatus.archived => 'archived',
    };

/// The list endpoint may send the cards as `data` itself or `data.listings`.
List<CarListingModel> carListingsFromJson(dynamic data) {
  final items = data is Map<String, dynamic> ? data['listings'] : data;
  return _maps(items).map(CarListingModel.fromJson).toList();
}

class CarListingModel extends CarListingEntity {
  const CarListingModel({
    required super.id,
    required super.reference,
    required super.title,
    required super.imageUrl,
    required super.agentCompany,
    required super.agentEmail,
    required super.city,
    required super.country,
    required super.dailyPrice,
    required super.currency,
    required super.submittedAt,
    required super.status,
  });

  factory CarListingModel.fromJson(Map<String, dynamic> json) =>
      CarListingModel(
        id: _string(json['id']),
        reference: _string(json['reference']),
        title: _string(json['title']),
        imageUrl: _string(json['image_url']),
        agentCompany: _string(json['agent_company']),
        agentEmail: _string(json['agent_email']),
        city: _string(json['city']),
        country: _string(json['country']),
        dailyPrice: _num(json['daily_price']),
        currency: _string(json['currency'] ?? 'USD'),
        submittedAt: _date(json['submitted_at']),
        status: carStatusFromJson(json['status'] as String?),
      );

  CarListingModel copyWith({CarListingStatus? status}) => CarListingModel(
        id: id,
        reference: reference,
        title: title,
        imageUrl: imageUrl,
        agentCompany: agentCompany,
        agentEmail: agentEmail,
        city: city,
        country: country,
        dailyPrice: dailyPrice,
        currency: currency,
        submittedAt: submittedAt,
        status: status ?? this.status,
      );
}

class CarAgentContactModel extends CarAgentContactEntity {
  const CarAgentContactModel({
    required super.company,
    required super.name,
    required super.email,
    required super.phone,
    required super.location,
  });

  factory CarAgentContactModel.fromJson(Map<String, dynamic> json) =>
      CarAgentContactModel(
        company: _string(json['company']),
        name: _string(json['name']),
        email: _string(json['email']),
        phone: _string(json['phone']),
        location: _string(json['location']),
      );
}

class CarDocumentModel extends CarDocumentEntity {
  const CarDocumentModel({
    required super.name,
    required super.sizeKb,
    super.url,
  });

  factory CarDocumentModel.fromJson(Map<String, dynamic> json) =>
      CarDocumentModel(
        name: _string(json['name']),
        sizeKb: _num(json['size_kb']).round(),
        url: json['url'] as String?,
      );
}

class CarListingDetailsModel extends CarListingDetailsEntity {
  const CarListingDetailsModel({
    required super.id,
    required super.reference,
    required super.title,
    required super.status,
    required super.images,
    required super.vin,
    required super.plate,
    required super.transmission,
    required super.drive,
    required super.seats,
    required super.doors,
    required super.fuel,
    required CarAgentContactModel super.agent,
    required super.dailyPrice,
    required super.currency,
    required super.weeklyDiscountPercent,
    required super.monthlyDiscountPercent,
    required super.deposit,
    required super.mileage,
    required super.insuranceType,
    required super.insuranceCompany,
    required List<CarDocumentModel> super.documents,
    required super.description,
    required super.features,
    super.registrationExpiry,
    super.insuranceExpiry,
    super.adminNotes,
  });

  factory CarListingDetailsModel.fromJson(Map<String, dynamic> json) {
    final agent = json['agent'];
    return CarListingDetailsModel(
      id: _string(json['id']),
      reference: _string(json['reference']),
      title: _string(json['title']),
      status: carStatusFromJson(json['status'] as String?),
      images: _strings(json['images']),
      vin: _string(json['vin']),
      plate: _string(json['plate']),
      transmission: _string(json['transmission']),
      drive: _string(json['drive']),
      seats: _num(json['seats']).toInt(),
      doors: _num(json['doors']).toInt(),
      fuel: _string(json['fuel']),
      agent: CarAgentContactModel.fromJson(
        agent is Map<String, dynamic> ? agent : const <String, dynamic>{},
      ),
      dailyPrice: _num(json['daily_price']),
      currency: _string(json['currency'] ?? 'USD'),
      weeklyDiscountPercent: _num(json['weekly_discount_percent']),
      monthlyDiscountPercent: _num(json['monthly_discount_percent']),
      deposit: _num(json['deposit']),
      mileage: _string(json['mileage']),
      registrationExpiry: _dateOrNull(json['registration_expiry']),
      insuranceType: _string(json['insurance_type']),
      insuranceCompany: _string(json['insurance_company']),
      insuranceExpiry: _dateOrNull(json['insurance_expiry']),
      documents:
          _maps(json['documents']).map(CarDocumentModel.fromJson).toList(),
      description: _string(json['description']),
      features: _strings(json['features']),
      adminNotes: _string(json['admin_notes']),
    );
  }
}
