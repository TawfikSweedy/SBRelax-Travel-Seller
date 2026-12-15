import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

/// Business Setup module: request count and the request list.
class BusinessSetupOverviewEntity extends Equatable {
  const BusinessSetupOverviewEntity({
    required this.totalRequests,
    required this.requests,
  });

  final int totalRequests;
  final List<ApprovalApplicationEntity> requests;

  @override
  List<Object?> get props => <Object?>[totalRequests, requests];
}

/// One answer from the request's dynamic form.
class FormFieldEntry extends Equatable {
  const FormFieldEntry({required this.label, required this.value});

  final String label;
  final String value;

  @override
  List<Object?> get props => <Object?>[label, value];
}

class CompanyPartnerEntity extends Equatable {
  const CompanyPartnerEntity({
    required this.name,
    required this.role,
    required this.ownershipPercent,
    required this.nationality,
    required this.email,
    required this.phone,
  });

  final String name;

  /// e.g. "Director & Shareholder".
  final String role;
  final num ownershipPercent;
  final String nationality;
  final String email;
  final String phone;

  @override
  List<Object?> get props =>
      <Object?>[name, role, ownershipPercent, nationality, email, phone];
}

class CompanyDocumentEntity extends Equatable {
  const CompanyDocumentEntity({
    required this.name,
    required this.ownerName,
    this.url,
  });

  final String name;

  /// The partner the document belongs to.
  final String ownerName;
  final String? url;

  @override
  List<Object?> get props => <Object?>[name, ownerName, url];
}

/// Everything the "Manage Company Request" page shows.
class CompanyRequestDetailsEntity extends Equatable {
  const CompanyRequestDetailsEntity({
    required this.id,
    required this.reference,
    required this.status,
    required this.dynamicFields,
    required this.proposedNames,
    required this.country,
    required this.legalEntity,
    required this.packageName,
    required this.registeredAddress,
    required this.currency,
    required this.totalCapital,
    required this.shareValue,
    required this.sharesCount,
    required this.basePrice,
    required this.discount,
    required this.finalTotal,
    required this.partners,
    required this.documents,
    this.businessActivity,
    this.agentCode,
    this.advisorNotes = '',
  });

  final String id;

  /// Shown as "Ref: 2C286CCC".
  final String reference;
  final ApprovalStatus status;
  final List<FormFieldEntry> dynamicFields;
  final List<String> proposedNames;
  final String country;
  final String legalEntity;
  final String packageName;
  final String? businessActivity;
  final String registeredAddress;
  final String currency;
  final num totalCapital;
  final num shareValue;
  final int sharesCount;
  final String? agentCode;
  final num basePrice;
  final num discount;
  final num finalTotal;
  final List<CompanyPartnerEntity> partners;
  final List<CompanyDocumentEntity> documents;

  /// Shown to the customer next to the workflow status.
  final String advisorNotes;

  @override
  List<Object?> get props => <Object?>[
        id,
        reference,
        status,
        dynamicFields,
        proposedNames,
        country,
        legalEntity,
        packageName,
        businessActivity,
        registeredAddress,
        currency,
        totalCapital,
        shareValue,
        sharesCount,
        agentCode,
        basePrice,
        discount,
        finalTotal,
        partners,
        documents,
        advisorNotes,
      ];
}

/// A file picked to email to the customer.
class EmailAttachment extends Equatable {
  const EmailAttachment({
    required this.path,
    required this.name,
    required this.sizeBytes,
  });

  /// The design's limit: PDF or image up to 5MB.
  static const int maxBytes = 5 * 1024 * 1024;
  static const List<String> allowedExtensions = <String>[
    'pdf',
    'jpg',
    'jpeg',
    'png',
  ];

  final String path;
  final String name;
  final int sizeBytes;

  bool get isTooLarge => sizeBytes > maxBytes;

  bool get hasAllowedType {
    final dot = name.lastIndexOf('.');
    return dot != -1 &&
        allowedExtensions.contains(name.substring(dot + 1).toLowerCase());
  }

  @override
  List<Object?> get props => <Object?>[path, name, sizeBytes];
}
