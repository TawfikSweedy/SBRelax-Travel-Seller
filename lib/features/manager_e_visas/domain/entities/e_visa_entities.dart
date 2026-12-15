import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

/// E-Visas module: headline counts and the application list.
class EVisasOverviewEntity extends Equatable {
  const EVisasOverviewEntity({
    required this.totalApplications,
    required this.underReview,
    required this.approved,
    required this.rejectedOrCancelled,
    required this.supportedCountries,
    required this.applications,
  });

  final int totalApplications;
  final int underReview;
  final int approved;
  final int rejectedOrCancelled;
  final int supportedCountries;
  final List<ApprovalApplicationEntity> applications;

  @override
  List<Object?> get props => <Object?>[
        totalApplications,
        underReview,
        approved,
        rejectedOrCancelled,
        supportedCountries,
        applications,
      ];
}

class ApplicationDocumentEntity extends Equatable {
  const ApplicationDocumentEntity({
    required this.name,
    required this.sizeKb,
    this.url,
  });

  final String name;
  final int sizeKb;
  final String? url;

  @override
  List<Object?> get props => <Object?>[name, sizeKb, url];
}

/// Everything the Application Review Center shows.
class EVisaApplicationDetailsEntity extends Equatable {
  const EVisaApplicationDetailsEntity({
    required this.id,
    required this.reference,
    required this.status,
    required this.passportCountry,
    required this.fullName,
    required this.passportNumber,
    required this.issuingAuthority,
    required this.dateOfBirth,
    required this.dateOfExpiry,
    required this.mrzLines,
    required this.destination,
    required this.travelDate,
    required this.stayDays,
    required this.visitPurpose,
    required this.email,
    required this.phone,
    required this.documents,
    this.photoUrl,
    this.reviewerNotes = '',
  });

  final String id;

  /// Shown as "#AAF5A2EB".
  final String reference;
  final ApprovalStatus status;
  final String passportCountry;
  final String fullName;
  final String passportNumber;
  final String issuingAuthority;
  final DateTime dateOfBirth;
  final DateTime dateOfExpiry;
  final List<String> mrzLines;
  final String destination;
  final DateTime travelDate;
  final int stayDays;
  final String visitPurpose;
  final String email;
  final String phone;
  final List<ApplicationDocumentEntity> documents;
  final String? photoUrl;
  final String reviewerNotes;

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        status,
        passportCountry,
        fullName,
        passportNumber,
        issuingAuthority,
        dateOfBirth,
        dateOfExpiry,
        mrzLines,
        destination,
        travelDate,
        stayDays,
        visitPurpose,
        email,
        phone,
        documents,
        photoUrl,
        reviewerNotes,
      ];
}
