import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/models/approvals_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';

class EVisasOverviewModel extends EVisasOverviewEntity {
  const EVisasOverviewModel({
    required super.totalApplications,
    required super.underReview,
    required super.approved,
    required super.rejectedOrCancelled,
    required super.supportedCountries,
    required List<ApprovalApplicationModel> super.applications,
  });

  factory EVisasOverviewModel.fromJson(Map<String, dynamic> json) {
    final items = json['applications'];
    int count(String key) => (json[key] as num?)?.toInt() ?? 0;
    return EVisasOverviewModel(
      totalApplications: count('total_applications'),
      underReview: count('under_review'),
      approved: count('approved'),
      rejectedOrCancelled: count('rejected_or_cancelled'),
      supportedCountries: count('supported_countries'),
      applications: items is List
          ? items
              .whereType<Map<String, dynamic>>()
              .map(ApprovalApplicationModel.fromJson)
              .toList()
          : const <ApprovalApplicationModel>[],
    );
  }
}

class ApplicationDocumentModel extends ApplicationDocumentEntity {
  const ApplicationDocumentModel({
    required super.name,
    required super.sizeKb,
    super.url,
  });

  factory ApplicationDocumentModel.fromJson(Map<String, dynamic> json) =>
      ApplicationDocumentModel(
        name: json['name'] as String? ?? '',
        sizeKb: (json['size_kb'] as num?)?.toInt() ?? 0,
        url: json['url'] as String?,
      );
}

class EVisaApplicationDetailsModel extends EVisaApplicationDetailsEntity {
  const EVisaApplicationDetailsModel({
    required super.id,
    required super.reference,
    required super.status,
    required super.passportCountry,
    required super.fullName,
    required super.passportNumber,
    required super.issuingAuthority,
    required super.dateOfBirth,
    required super.dateOfExpiry,
    required super.mrzLines,
    required super.destination,
    required super.travelDate,
    required super.stayDays,
    required super.visitPurpose,
    required super.email,
    required super.phone,
    required List<ApplicationDocumentModel> super.documents,
    super.photoUrl,
    super.reviewerNotes,
  });

  factory EVisaApplicationDetailsModel.fromJson(Map<String, dynamic> json) {
    DateTime date(String key) =>
        DateTime.tryParse(json[key] as String? ?? '') ??
        DateTime.fromMillisecondsSinceEpoch(0);
    String text(String key) => json[key] as String? ?? '';
    final mrz = json['mrz'];
    final docs = json['documents'];
    return EVisaApplicationDetailsModel(
      id: '${json['id'] ?? ''}',
      reference: text('reference'),
      status: approvalStatusFromJson(json['status'] as String?),
      passportCountry: text('passport_country'),
      fullName: text('full_name'),
      passportNumber: text('passport_number'),
      issuingAuthority: text('issuing_authority'),
      dateOfBirth: date('date_of_birth'),
      dateOfExpiry: date('date_of_expiry'),
      mrzLines: mrz is List ? mrz.whereType<String>().toList() : const [],
      destination: text('destination'),
      travelDate: date('travel_date'),
      stayDays: (json['stay_days'] as num?)?.toInt() ?? 0,
      visitPurpose: text('visit_purpose'),
      email: text('email'),
      phone: text('phone'),
      documents: docs is List
          ? docs
              .whereType<Map<String, dynamic>>()
              .map(ApplicationDocumentModel.fromJson)
              .toList()
          : const <ApplicationDocumentModel>[],
      photoUrl: json['photo_url'] as String?,
      reviewerNotes: text('reviewer_notes'),
    );
  }
}
