import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/data/datasources/business_setup_remote_datasource.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late BusinessSetupRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = BusinessSetupRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('a saved status shows in the list and the details', () async {
    await dataSource.saveStatus(
      id: 'bs-1',
      status: ApprovalStatus.approved,
      advisorNotes: 'Licence issued',
    );

    final details = await dataSource.getRequest('bs-1');
    expect(details.status, ApprovalStatus.approved);
    expect(details.advisorNotes, 'Licence issued');

    final overview = await dataSource.getRequests();
    expect(overview.totalRequests, 90);
    expect(
      overview.requests.firstWhere((r) => r.id == 'bs-1').status,
      ApprovalStatus.approved,
    );
  });

  test('an unknown id is a 404', () {
    expect(
      () => dataSource.getRequest('nope'),
      throwsA(
        isA<ServerException>().having((e) => e.statusCode, 'status', 404),
      ),
    );
  });
}
