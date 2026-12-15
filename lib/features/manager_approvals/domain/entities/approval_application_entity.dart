import 'package:equatable/equatable.dart';

enum ApprovalKind { eVisa, businessSetup }

enum ApprovalStatus { submitted, underReview, approved, rejected, cancelled }

/// A paid client application waiting for an admin's document review.
class ApprovalApplicationEntity extends Equatable {
  const ApprovalApplicationEntity({
    required this.id,
    required this.kind,
    required this.applicantName,
    required this.email,
    required this.phone,
    required this.targetCountry,
    required this.status,
    required this.submittedAt,
    this.maskedPassport,
    this.proposedName,
    this.alternativeNames = const <String>[],
    this.packageName,
    this.agentCode,
  });

  final String id;
  final ApprovalKind kind;
  final String applicantName;
  final String email;
  final String phone;
  final String targetCountry;
  final ApprovalStatus status;
  final DateTime submittedAt;

  // E-Visa only.
  final String? maskedPassport;

  // Business setup only.
  final String? proposedName;
  final List<String> alternativeNames;
  final String? packageName;
  final String? agentCode;

  @override
  List<Object?> get props => <Object?>[
        id,
        kind,
        applicantName,
        email,
        phone,
        targetCountry,
        status,
        submittedAt,
        maskedPassport,
        proposedName,
        alternativeNames,
        packageName,
        agentCode,
      ];
}

class ApprovalsOverviewEntity extends Equatable {
  const ApprovalsOverviewEntity({
    required this.pendingEVisas,
    required this.pendingCompanySetups,
    required this.applications,
  });

  final int pendingEVisas;
  final int pendingCompanySetups;
  final List<ApprovalApplicationEntity> applications;

  int get totalPending => pendingEVisas + pendingCompanySetups;

  @override
  List<Object?> get props =>
      <Object?>[pendingEVisas, pendingCompanySetups, applications];
}
