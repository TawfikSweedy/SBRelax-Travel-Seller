import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/data/models/business_setup_models.dart';

void main() {
  test('overview falls back to the list length for the total', () {
    final model = BusinessSetupOverviewModel.fromJson(const <String, dynamic>{
      'requests': <dynamic>[
        <String, dynamic>{'id': 'bs-1', 'kind': 'business_setup'},
      ],
    });
    expect(model.totalRequests, 1);
    expect(model.requests.single.kind, ApprovalKind.businessSetup);
  });

  test('details parse nested partners, documents and money', () {
    final model = CompanyRequestDetailsModel.fromJson(const <String, dynamic>{
      'id': 'bs-1',
      'reference': '2C286CCC',
      'status': 'approved',
      'dynamic_fields': <dynamic>[
        <String, dynamic>{'label': 'Employees', 'value': 12},
      ],
      'proposed_names': <dynamic>['Nasser Trading', 'Kilima Imports'],
      'total_capital': 2000,
      'shares_count': 2000.0,
      'final_total': 600,
      'partners': <dynamic>[
        <String, dynamic>{'name': 'Ali Nasser', 'ownership_percent': 100},
      ],
      'documents': <dynamic>[
        <String, dynamic>{'name': 'Passport Copy', 'owner_name': 'Ali Nasser'},
      ],
    });
    expect(model.status, ApprovalStatus.approved);
    expect(model.dynamicFields.single.value, '12');
    expect(model.proposedNames, hasLength(2));
    expect(model.sharesCount, 2000);
    expect(model.currency, 'USD');
    expect(model.businessActivity, isNull);
    expect(model.partners.single.ownershipPercent, 100);
    expect(model.documents.single.ownerName, 'Ali Nasser');
  });
}
