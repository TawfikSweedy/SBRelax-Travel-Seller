import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/models/approvals_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/data/models/e_visa_models.dart';

abstract class EVisasRemoteDataSource {
  Future<EVisasOverviewModel> getApplications();

  Future<EVisaApplicationDetailsModel> getApplication(String id);

  Future<void> applyDecision({
    required String id,
    required ApprovalStatus status,
    required String notes,
  });
}

class EVisasRemoteDataSourceImpl implements EVisasRemoteDataSource {
  EVisasRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the e-visa APIs are ready.
  final _DummyEVisas _dummy = _DummyEVisas();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  Map<String, dynamic> _data(dynamic body) {
    final data = body is Map<String, dynamic> ? body['data'] : null;
    return data is Map<String, dynamic> ? data : const <String, dynamic>{};
  }

  @override
  Future<EVisasOverviewModel> getApplications() async {
    if (await _isDummy()) return _dummy.overview();
    final response = await dioClient.get(ApiEndpoints.managerEVisas);
    return EVisasOverviewModel.fromJson(_data(response.data));
  }

  @override
  Future<EVisaApplicationDetailsModel> getApplication(String id) async {
    if (await _isDummy()) return _dummy.details(id);
    final response = await dioClient.get(ApiEndpoints.managerEVisa(id));
    return EVisaApplicationDetailsModel.fromJson(_data(response.data));
  }

  @override
  Future<void> applyDecision({
    required String id,
    required ApprovalStatus status,
    required String notes,
  }) async {
    if (await _isDummy()) return _dummy.applyDecision(id, status, notes);
    await dioClient.post(
      ApiEndpoints.managerEVisaDecision(id),
      data: <String, dynamic>{
        'status': approvalStatusToJson(status),
        'reviewer_notes': notes,
      },
    );
  }
}

/// In-memory e-visas so a decision shows up in the lists until restart.
class _DummyEVisas {
  final Map<String, EVisaApplicationDetailsModel> _byId =
      <String, EVisaApplicationDetailsModel>{
    for (final d in _seed) d.id: d,
  };

  final Map<String, DateTime> _submittedAt = <String, DateTime>{
    'ev-1': DateTime(2026, 11, 22, 22, 46),
    'ev-2': DateTime(2026, 10, 29, 1, 1),
    'ev-3': DateTime(2026, 10, 12, 9, 20),
  };

  EVisasOverviewModel overview() => EVisasOverviewModel(
        totalApplications: 11,
        underReview: 9,
        approved: 2,
        rejectedOrCancelled: 0,
        supportedCountries: 8,
        applications: <ApprovalApplicationModel>[
          for (final d in _byId.values)
            ApprovalApplicationModel(
              id: d.id,
              kind: ApprovalKind.eVisa,
              applicantName: d.fullName,
              email: d.email,
              phone: d.phone,
              targetCountry: d.destination,
              status: d.status,
              submittedAt: _submittedAt[d.id]!,
              maskedPassport: _mask(d.passportNumber),
            ),
        ],
      );

  EVisaApplicationDetailsModel details(String id) {
    final d = _byId[id];
    if (d == null) {
      throw const ServerException(
        message: 'Application not found.',
        statusCode: 404,
      );
    }
    return d;
  }

  void applyDecision(String id, ApprovalStatus status, String notes) {
    final d = details(id);
    _byId[id] = EVisaApplicationDetailsModel(
      id: d.id,
      reference: d.reference,
      status: status,
      passportCountry: d.passportCountry,
      fullName: d.fullName,
      passportNumber: d.passportNumber,
      issuingAuthority: d.issuingAuthority,
      dateOfBirth: d.dateOfBirth,
      dateOfExpiry: d.dateOfExpiry,
      mrzLines: d.mrzLines,
      destination: d.destination,
      travelDate: d.travelDate,
      stayDays: d.stayDays,
      visitPurpose: d.visitPurpose,
      email: d.email,
      phone: d.phone,
      documents: d.documents.cast<ApplicationDocumentModel>(),
      reviewerNotes: notes,
    );
  }

  static String _mask(String passport) => passport.length <= 4
      ? passport
      : '${'•' * (passport.length - 4)}'
          '${passport.substring(passport.length - 4)}';

  static const List<ApplicationDocumentModel> _docs =
      <ApplicationDocumentModel>[
    ApplicationDocumentModel(name: 'Passport Copy', sizeKb: 24),
    ApplicationDocumentModel(name: 'Personal Photo', sizeKb: 24),
  ];

  static final List<EVisaApplicationDetailsModel> _seed =
      <EVisaApplicationDetailsModel>[
    EVisaApplicationDetailsModel(
      id: 'ev-1',
      reference: 'AAF5A2EB',
      status: ApprovalStatus.submitted,
      passportCountry: 'Rwanda',
      fullName: 'Grace Uwase',
      passportNumber: 'PC1184229',
      issuingAuthority: 'Rwanda',
      dateOfBirth: DateTime(1994, 3, 14),
      dateOfExpiry: DateTime(2030, 3, 3),
      mrzLines: const <String>[
        'P<RWA<<UWASE<<GRACE<<<<<<<<<<<<<<<<<<<<<<<',
        'PC11842297RWA9403142<3003030<<<<<<<<<<<<<<6',
      ],
      destination: 'Oman',
      travelDate: DateTime(2026, 12, 20),
      stayDays: 30,
      visitPurpose: 'Tourism',
      email: 'grace.u@mail.com',
      phone: '+250 788 000 111',
      documents: _docs,
    ),
    EVisaApplicationDetailsModel(
      id: 'ev-2',
      reference: 'B71C09D4',
      status: ApprovalStatus.underReview,
      passportCountry: 'Egypt',
      fullName: 'Hassan Omar',
      passportNumber: 'A2316778',
      issuingAuthority: 'Egypt',
      dateOfBirth: DateTime(1989, 7, 2),
      dateOfExpiry: DateTime(2031, 5, 18),
      mrzLines: const <String>[
        'P<EGY<<OMAR<<HASSAN<<<<<<<<<<<<<<<<<<<<<<<',
        'A23167784EGY8907021<3105186<<<<<<<<<<<<<<2',
      ],
      destination: 'Tanzania',
      travelDate: DateTime(2027, 1, 8),
      stayDays: 14,
      visitPurpose: 'Business',
      email: 'hassan.o@mail.com',
      phone: '+20 100 555 7788',
      documents: _docs,
    ),
    EVisaApplicationDetailsModel(
      id: 'ev-3',
      reference: 'C4E2918F',
      status: ApprovalStatus.approved,
      passportCountry: 'China',
      fullName: 'Li Wei',
      passportNumber: 'E9874410',
      issuingAuthority: 'China',
      dateOfBirth: DateTime(1991, 11, 23),
      dateOfExpiry: DateTime(2032, 9, 1),
      mrzLines: const <String>[
        'P<CHN<<LI<<WEI<<<<<<<<<<<<<<<<<<<<<<<<<<<<',
        'E98744105CHN9111237<3209011<<<<<<<<<<<<<<8',
      ],
      destination: 'Egypt',
      travelDate: DateTime(2026, 11, 2),
      stayDays: 21,
      visitPurpose: 'Tourism',
      email: 'li.wei@mail.com',
      phone: '+86 138 0000 1234',
      documents: _docs,
    ),
  ];
}
