import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/models/approvals_overview_model.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

abstract class ManagerApprovalsRemoteDataSource {
  Future<ApprovalsOverviewModel> getPendingApprovals();
}

class ManagerApprovalsRemoteDataSourceImpl
    implements ManagerApprovalsRemoteDataSource {
  const ManagerApprovalsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  @override
  Future<ApprovalsOverviewModel> getPendingApprovals() async {
    // TODO(backend): remove dummy data when the approvals API is ready.
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    if (token == 'dummy_access_token') return _dummy();

    final response = await dioClient.get(ApiEndpoints.managerApprovals);
    final data =
        response.data is Map<String, dynamic> ? response.data['data'] : null;
    return ApprovalsOverviewModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  static ApprovalsOverviewModel _dummy() => ApprovalsOverviewModel(
        pendingEVisas: 10,
        pendingCompanySetups: 82,
        applications: <ApprovalApplicationModel>[
          ApprovalApplicationModel(
            id: 'ev-1',
            kind: ApprovalKind.eVisa,
            applicantName: 'Grace Uwase',
            email: 'grace.u@mail.com',
            phone: '+250 788 000 111',
            targetCountry: 'Oman',
            status: ApprovalStatus.submitted,
            submittedAt: DateTime(2026, 11, 22, 22, 46),
            maskedPassport: '••••••2290',
          ),
          ApprovalApplicationModel(
            id: 'bs-1',
            kind: ApprovalKind.businessSetup,
            applicantName: 'Ali Nasser',
            email: 'ali.n@mail.com',
            phone: '+255 700 111 222',
            targetCountry: 'Tanzania',
            status: ApprovalStatus.submitted,
            submittedAt: DateTime(2026, 11, 21),
            proposedName: 'Nasser Trading',
            alternativeNames: const <String>['Kilima Imports', 'Nasser Group'],
            packageName: 'CUSTOM',
            agentCode: '914686',
          ),
          ApprovalApplicationModel(
            id: 'ev-2',
            kind: ApprovalKind.eVisa,
            applicantName: 'Hassan Omar',
            email: 'hassan.o@mail.com',
            phone: '+20 100 555 7788',
            targetCountry: 'Tanzania',
            status: ApprovalStatus.underReview,
            submittedAt: DateTime(2026, 10, 29, 1, 1),
            maskedPassport: '••••6778',
          ),
        ],
      );
}
