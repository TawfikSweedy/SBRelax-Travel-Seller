import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/data/models/e_visa_models.dart';

void main() {
  test('overview parses counts and applications', () {
    final model = EVisasOverviewModel.fromJson(const <String, dynamic>{
      'total_applications': 11,
      'under_review': 9,
      'approved': 2,
      'rejected_or_cancelled': 0,
      'supported_countries': 8,
      'applications': <dynamic>[
        <String, dynamic>{
          'id': 7,
          'applicant_name': 'Li Wei',
          'status': 'approved',
          'submitted_at': '2026-10-12T09:20:00',
        },
      ],
    });
    expect(model.totalApplications, 11);
    expect(model.underReview, 9);
    expect(model.supportedCountries, 8);
    expect(model.applications.single.id, '7');
    expect(model.applications.single.status, ApprovalStatus.approved);
  });

  test('details parse every field and tolerate missing ones', () {
    final model = EVisaApplicationDetailsModel.fromJson(const <String, dynamic>{
      'id': 'ev-1',
      'reference': 'AAF5A2EB',
      'status': 'under_review',
      'passport_country': 'Rwanda',
      'full_name': 'Grace Uwase',
      'date_of_birth': '1994-03-14',
      'mrz': <dynamic>['P<RWA', 'PC118'],
      'stay_days': 30,
      'documents': <dynamic>[
        <String, dynamic>{'name': 'Passport Copy', 'size_kb': 24},
      ],
    });
    expect(model.status, ApprovalStatus.underReview);
    expect(model.dateOfBirth, DateTime(1994, 3, 14));
    expect(model.mrzLines, hasLength(2));
    expect(model.stayDays, 30);
    expect(model.documents.single.sizeKb, 24);
    expect(model.email, isEmpty);
    expect(model.reviewerNotes, isEmpty);
  });
}
