import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/models/approvals_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/data/models/business_setup_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

abstract class BusinessSetupRemoteDataSource {
  Future<BusinessSetupOverviewModel> getRequests();

  Future<CompanyRequestDetailsModel> getRequest(String id);

  Future<void> saveStatus({
    required String id,
    required ApprovalStatus status,
    required String advisorNotes,
  });

  Future<void> sendAttachment({
    required String id,
    required EmailAttachment attachment,
    required String subject,
    required String message,
  });
}

class BusinessSetupRemoteDataSourceImpl
    implements BusinessSetupRemoteDataSource {
  BusinessSetupRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the business setup APIs are
  // ready.
  final _DummyBusinessSetups _dummy = _DummyBusinessSetups();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  Map<String, dynamic> _data(dynamic body) {
    final data = body is Map<String, dynamic> ? body['data'] : null;
    return data is Map<String, dynamic> ? data : const <String, dynamic>{};
  }

  @override
  Future<BusinessSetupOverviewModel> getRequests() async {
    if (await _isDummy()) return _dummy.overview();
    final response = await dioClient.get(ApiEndpoints.managerBusinessSetups);
    return BusinessSetupOverviewModel.fromJson(_data(response.data));
  }

  @override
  Future<CompanyRequestDetailsModel> getRequest(String id) async {
    if (await _isDummy()) return _dummy.details(id);
    final response = await dioClient.get(ApiEndpoints.managerBusinessSetup(id));
    return CompanyRequestDetailsModel.fromJson(_data(response.data));
  }

  @override
  Future<void> saveStatus({
    required String id,
    required ApprovalStatus status,
    required String advisorNotes,
  }) async {
    if (await _isDummy()) return _dummy.saveStatus(id, status, advisorNotes);
    await dioClient.post(
      ApiEndpoints.managerBusinessSetupStatus(id),
      data: <String, dynamic>{
        'status': approvalStatusToJson(status),
        'advisor_notes': advisorNotes,
      },
    );
  }

  @override
  Future<void> sendAttachment({
    required String id,
    required EmailAttachment attachment,
    required String subject,
    required String message,
  }) async {
    if (await _isDummy()) {
      _dummy.details(id);
      return;
    }
    await dioClient.post(
      ApiEndpoints.managerBusinessSetupEmail(id),
      data: FormData.fromMap(<String, dynamic>{
        'file': await MultipartFile.fromFile(
          attachment.path,
          filename: attachment.name,
        ),
        if (subject.isNotEmpty) 'subject': subject,
        if (message.isNotEmpty) 'message': message,
      }),
    );
  }
}

/// In-memory requests so a saved status shows up until restart.
class _DummyBusinessSetups {
  final Map<String, ApprovalStatus> _status = <String, ApprovalStatus>{
    'bs-1': ApprovalStatus.submitted,
    'bs-2': ApprovalStatus.underReview,
  };
  final Map<String, String> _notes = <String, String>{};

  BusinessSetupOverviewModel overview() => BusinessSetupOverviewModel(
        totalRequests: 90,
        requests: <ApprovalApplicationModel>[
          ApprovalApplicationModel(
            id: 'bs-1',
            kind: ApprovalKind.businessSetup,
            applicantName: 'Ali Nasser',
            email: 'ali.n@mail.com',
            phone: '+255 700 111 222',
            targetCountry: 'Tanzania',
            status: _status['bs-1']!,
            submittedAt: DateTime(2026, 11, 21),
            proposedName: 'Nasser Trading',
            alternativeNames: const <String>['Kilima Imports', 'Nasser Group'],
            packageName: 'CUSTOM',
            agentCode: '914686',
          ),
          ApprovalApplicationModel(
            id: 'bs-2',
            kind: ApprovalKind.businessSetup,
            applicantName: 'Mariam Said',
            email: 'mariam.s@mail.com',
            phone: '+968 9900 1122',
            targetCountry: 'Oman',
            status: _status['bs-2']!,
            submittedAt: DateTime(2026, 10, 7),
            proposedName: 'Said Logistics',
            alternativeNames: const <String>['Said Freight', 'MS Cargo'],
            packageName: 'CUSTOM',
          ),
        ],
      );

  CompanyRequestDetailsModel details(String id) {
    final status = _status[id];
    if (status == null) {
      throw const ServerException(
        message: 'Request not found.',
        statusCode: 404,
      );
    }
    final notes = _notes[id] ?? '';
    return id == 'bs-1'
        ? CompanyRequestDetailsModel(
            id: id,
            reference: '2C286CCC',
            status: status,
            dynamicFields: const <FormFieldEntry>[],
            proposedNames: const <String>[
              'Nasser Trading',
              'Kilima Imports',
              'Nasser Group',
            ],
            country: 'Tanzania',
            legalEntity: 'LLC',
            packageName: 'CUSTOM',
            registeredAddress: 'Virtual Registered Address',
            currency: 'USD',
            totalCapital: 2000,
            shareValue: 1,
            sharesCount: 2000,
            agentCode: '914686',
            basePrice: 600,
            discount: 0,
            finalTotal: 600,
            partners: const <CompanyPartnerEntity>[
              CompanyPartnerEntity(
                name: 'Ali Nasser',
                role: 'Director & Shareholder',
                ownershipPercent: 100,
                nationality: 'tz',
                email: 'ali.n@mail.com',
                phone: '+255 700 111 222',
              ),
            ],
            documents: const <CompanyDocumentEntity>[
              CompanyDocumentEntity(
                name: 'Passport Copy',
                ownerName: 'Ali Nasser',
              ),
              CompanyDocumentEntity(
                name: 'Proof of Address',
                ownerName: 'Ali Nasser',
              ),
            ],
            advisorNotes: notes,
          )
        : CompanyRequestDetailsModel(
            id: id,
            reference: '7F1B04A9',
            status: status,
            dynamicFields: const <FormFieldEntry>[
              FormFieldEntry(label: 'Office type', value: 'Warehouse'),
              FormFieldEntry(label: 'Employees', value: '12'),
            ],
            proposedNames: const <String>[
              'Said Logistics',
              'Said Freight',
              'MS Cargo',
            ],
            country: 'Oman',
            legalEntity: 'LLC',
            packageName: 'CUSTOM',
            businessActivity: 'Freight forwarding',
            registeredAddress: 'Muscat, Al Khuwair',
            currency: 'USD',
            totalCapital: 50000,
            shareValue: 10,
            sharesCount: 5000,
            basePrice: 1200,
            discount: 100,
            finalTotal: 1100,
            partners: const <CompanyPartnerEntity>[
              CompanyPartnerEntity(
                name: 'Mariam Said',
                role: 'Director & Shareholder',
                ownershipPercent: 60,
                nationality: 'om',
                email: 'mariam.s@mail.com',
                phone: '+968 9900 1122',
              ),
              CompanyPartnerEntity(
                name: 'Khalid Said',
                role: 'Shareholder',
                ownershipPercent: 40,
                nationality: 'om',
                email: 'khalid.s@mail.com',
                phone: '+968 9900 3344',
              ),
            ],
            documents: const <CompanyDocumentEntity>[
              CompanyDocumentEntity(
                name: 'Passport Copy',
                ownerName: 'Mariam Said',
              ),
            ],
            advisorNotes: notes,
          );
  }

  void saveStatus(String id, ApprovalStatus status, String notes) {
    details(id);
    _status[id] = status;
    _notes[id] = notes;
  }
}
