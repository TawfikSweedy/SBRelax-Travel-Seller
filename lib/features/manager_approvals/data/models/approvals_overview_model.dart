import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

class ApprovalsOverviewModel extends ApprovalsOverviewEntity {
  const ApprovalsOverviewModel({
    required super.pendingEVisas,
    required super.pendingCompanySetups,
    required List<ApprovalApplicationModel> super.applications,
  });

  factory ApprovalsOverviewModel.fromJson(Map<String, dynamic> json) {
    final items = json['applications'];
    return ApprovalsOverviewModel(
      pendingEVisas: (json['pending_e_visas'] as num?)?.toInt() ?? 0,
      pendingCompanySetups:
          (json['pending_company_setups'] as num?)?.toInt() ?? 0,
      applications: items is List
          ? items
              .whereType<Map<String, dynamic>>()
              .map(ApprovalApplicationModel.fromJson)
              .toList()
          : const <ApprovalApplicationModel>[],
    );
  }
}

class ApprovalApplicationModel extends ApprovalApplicationEntity {
  const ApprovalApplicationModel({
    required super.id,
    required super.kind,
    required super.applicantName,
    required super.email,
    required super.phone,
    required super.targetCountry,
    required super.status,
    required super.submittedAt,
    super.maskedPassport,
    super.proposedName,
    super.alternativeNames,
    super.packageName,
    super.agentCode,
  });

  factory ApprovalApplicationModel.fromJson(Map<String, dynamic> json) {
    final alt = json['alternative_names'];
    return ApprovalApplicationModel(
      id: '${json['id'] ?? ''}',
      kind: json['kind'] == 'business_setup'
          ? ApprovalKind.businessSetup
          : ApprovalKind.eVisa,
      applicantName: json['applicant_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      targetCountry: json['target_country'] as String? ?? '',
      status: approvalStatusFromJson(json['status'] as String?),
      submittedAt: DateTime.tryParse(json['submitted_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      maskedPassport: json['masked_passport'] as String?,
      proposedName: json['proposed_name'] as String?,
      alternativeNames:
          alt is List ? alt.whereType<String>().toList() : const <String>[],
      packageName: json['package'] as String?,
      agentCode: json['agent_code'] as String?,
    );
  }
}

/// API status string to [ApprovalStatus]; unknown values count as submitted.
ApprovalStatus approvalStatusFromJson(String? value) => switch (value) {
      'under_review' => ApprovalStatus.underReview,
      'approved' => ApprovalStatus.approved,
      'rejected' => ApprovalStatus.rejected,
      'cancelled' => ApprovalStatus.cancelled,
      _ => ApprovalStatus.submitted,
    };

String approvalStatusToJson(ApprovalStatus status) => switch (status) {
      ApprovalStatus.submitted => 'submitted',
      ApprovalStatus.underReview => 'under_review',
      ApprovalStatus.approved => 'approved',
      ApprovalStatus.rejected => 'rejected',
      ApprovalStatus.cancelled => 'cancelled',
    };
