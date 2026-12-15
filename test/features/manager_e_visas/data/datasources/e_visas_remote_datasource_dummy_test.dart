import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/data/datasources/e_visas_remote_datasource.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late EVisasRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = EVisasRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('a decision shows in the list and the details', () async {
    await dataSource.applyDecision(
      id: 'ev-1',
      status: ApprovalStatus.rejected,
      notes: 'Blurry photo',
    );

    final details = await dataSource.getApplication('ev-1');
    expect(details.status, ApprovalStatus.rejected);
    expect(details.reviewerNotes, 'Blurry photo');

    final overview = await dataSource.getApplications();
    final row = overview.applications.firstWhere((a) => a.id == 'ev-1');
    expect(row.status, ApprovalStatus.rejected);
    expect(row.maskedPassport, endsWith('4229'));
  });

  test('an unknown id is a 404', () {
    expect(
      () => dataSource.getApplication('nope'),
      throwsA(
        isA<ServerException>().having((e) => e.statusCode, 'status', 404),
      ),
    );
  });
}
