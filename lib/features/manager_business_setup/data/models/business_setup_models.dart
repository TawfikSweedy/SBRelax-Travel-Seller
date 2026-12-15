import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/models/approvals_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

List<Map<String, dynamic>> _maps(dynamic value) => value is List
    ? value.whereType<Map<String, dynamic>>().toList()
    : const <Map<String, dynamic>>[];

class BusinessSetupOverviewModel extends BusinessSetupOverviewEntity {
  const BusinessSetupOverviewModel({
    required super.totalRequests,
    required List<ApprovalApplicationModel> super.requests,
  });

  factory BusinessSetupOverviewModel.fromJson(Map<String, dynamic> json) {
    final requests =
        _maps(json['requests']).map(ApprovalApplicationModel.fromJson).toList();
    return BusinessSetupOverviewModel(
      totalRequests:
          (json['total_requests'] as num?)?.toInt() ?? requests.length,
      requests: requests,
    );
  }
}

class CompanyRequestDetailsModel extends CompanyRequestDetailsEntity {
  const CompanyRequestDetailsModel({
    required super.id,
    required super.reference,
    required super.status,
    required super.dynamicFields,
    required super.proposedNames,
    required super.country,
    required super.legalEntity,
    required super.packageName,
    required super.registeredAddress,
    required super.currency,
    required super.totalCapital,
    required super.shareValue,
    required super.sharesCount,
    required super.basePrice,
    required super.discount,
    required super.finalTotal,
    required super.partners,
    required super.documents,
    super.businessActivity,
    super.agentCode,
    super.advisorNotes,
  });

  factory CompanyRequestDetailsModel.fromJson(Map<String, dynamic> json) {
    String text(String key) => json[key] as String? ?? '';
    num number(String key) => json[key] as num? ?? 0;
    final names = json['proposed_names'];

    return CompanyRequestDetailsModel(
      id: '${json['id'] ?? ''}',
      reference: text('reference'),
      status: approvalStatusFromJson(json['status'] as String?),
      dynamicFields: <FormFieldEntry>[
        for (final f in _maps(json['dynamic_fields']))
          FormFieldEntry(
            label: f['label'] as String? ?? '',
            value: '${f['value'] ?? ''}',
          ),
      ],
      proposedNames:
          names is List ? names.whereType<String>().toList() : const [],
      country: text('country'),
      legalEntity: text('legal_entity'),
      packageName: text('package'),
      businessActivity: json['business_activity'] as String?,
      registeredAddress: text('registered_address'),
      currency: json['currency'] as String? ?? 'USD',
      totalCapital: number('total_capital'),
      shareValue: number('share_value'),
      sharesCount: number('shares_count').toInt(),
      agentCode: json['agent_code'] as String?,
      basePrice: number('base_price'),
      discount: number('discount'),
      finalTotal: number('final_total'),
      partners: <CompanyPartnerEntity>[
        for (final p in _maps(json['partners']))
          CompanyPartnerEntity(
            name: p['name'] as String? ?? '',
            role: p['role'] as String? ?? '',
            ownershipPercent: p['ownership_percent'] as num? ?? 0,
            nationality: p['nationality'] as String? ?? '',
            email: p['email'] as String? ?? '',
            phone: p['phone'] as String? ?? '',
          ),
      ],
      documents: <CompanyDocumentEntity>[
        for (final d in _maps(json['documents']))
          CompanyDocumentEntity(
            name: d['name'] as String? ?? '',
            ownerName: d['owner_name'] as String? ?? '',
            url: d['url'] as String?,
          ),
      ],
      advisorNotes: text('advisor_notes'),
    );
  }
}
