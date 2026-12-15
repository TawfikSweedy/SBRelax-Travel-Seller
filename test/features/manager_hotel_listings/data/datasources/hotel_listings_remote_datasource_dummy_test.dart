import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/data/datasources/hotel_listings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late HotelListingsRemoteDataSourceImpl dataSource;
  const joseph = '7c1e2a90-4b3d-4f6e-9a12-5d8e0b3c7f41';

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = HotelListingsRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('agents start with 2 waiting out of 5', () async {
    final o = await dataSource.getAgentAccounts();
    expect(o.newApplications, 2);
    expect(o.approvedActive, 3);
    expect(o.rejected, 0);
    expect(o.total, 5);
  });

  test('a rejected agent leaves the waiting list and counts as rejected',
      () async {
    await dataSource.applyAgentDecision(
      id: joseph,
      decision: AgentDecision.reject,
      notes: 'Fake licence',
    );

    final o = await dataSource.getAgentAccounts();
    expect(o.pendingAccounts.map((a) => a.id), isNot(contains(joseph)));
    expect(o.rejected, 1);
    final a = await dataSource.getAgentAccount(joseph);
    expect(a.status, AgentAccountStatus.rejected);
    expect(a.adminNotes, 'Fake licence');
  });

  test('returning an unverified agent to review waits for the email again',
      () async {
    await dataSource.applyAgentDecision(
      id: joseph,
      decision: AgentDecision.returnUnderReview,
      notes: '',
    );
    final a = await dataSource.getAgentAccount(joseph);
    expect(a.status, AgentAccountStatus.pendingEmail);
  });

  test('a hotel decision updates its status, counts and notes', () async {
    final before = await dataSource.getHotelListings();
    expect(before.total, 7);
    expect(before.newSubmissions, 1);

    await dataSource.applyHotelDecision(
      id: 'h-1',
      decision: HotelDecision.approvePublish,
      notes: 'Looks great',
    );

    final after = await dataSource.getHotelListings();
    expect(after.newSubmissions, 0);
    expect(after.approved, before.approved + 1);
    final d = await dataSource.getHotelListing('h-1');
    expect(d.status, HotelListingStatus.approved);
    expect(d.adminNotes, 'Looks great');
    expect(d.images, hasLength(7));
  });

  test('unknown ids throw a ServerException', () {
    expect(
      () => dataSource.getHotelListing('nope'),
      throwsA(isA<ServerException>()),
    );
    expect(
      () => dataSource.getAgentAccount('nope'),
      throwsA(isA<ServerException>()),
    );
  });
}
