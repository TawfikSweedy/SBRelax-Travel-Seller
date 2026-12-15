import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/models/approvals_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

void main() {
  test('parses e-visa and business setup applications', () {
    final model = ApprovalsOverviewModel.fromJson(const <String, dynamic>{
      'pending_e_visas': 1,
      'pending_company_setups': 2,
      'applications': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 7,
          'kind': 'e_visa',
          'status': 'under_review',
          'submitted_at': '2026-11-22T22:46:00',
          'masked_passport': '••••1234',
        },
        <String, dynamic>{
          'id': 'b1',
          'kind': 'business_setup',
          'alternative_names': <String>['A', 'B'],
          'package': 'CUSTOM',
        },
      ],
    });

    expect(model.totalPending, 3);
    final visa = model.applications.first;
    expect(visa.id, '7');
    expect(visa.kind, ApprovalKind.eVisa);
    expect(visa.status, ApprovalStatus.underReview);
    expect(visa.submittedAt, DateTime(2026, 11, 22, 22, 46));
    final company = model.applications.last;
    expect(company.kind, ApprovalKind.businessSetup);
    expect(company.status, ApprovalStatus.submitted);
    expect(company.alternativeNames, <String>['A', 'B']);
  });
}
