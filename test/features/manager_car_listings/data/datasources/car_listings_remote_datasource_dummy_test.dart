import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/data/datasources/car_listings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late CarListingsRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = CarListingsRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('starts with the design cars first', () async {
    final cars = await dataSource.getCarListings();
    expect(cars.take(3).map((c) => c.title), <String>[
      'Toyota Prado 2025',
      'Hyundai Elantra 2022',
      'Mercedes-Benz E-Class 2026',
    ]);
    expect(cars.first.status, CarListingStatus.submitted);
  });

  test('the Prado details match the design', () async {
    final d = await dataSource.getCarListing('c-1');
    expect(d.vin, 'JTEBU3FJ5PK210448');
    expect(d.images, hasLength(10));
    expect(d.documents, hasLength(3));
    expect(d.features, hasLength(10));
  });

  test('a saved decision updates the card and keeps the notes', () async {
    await dataSource.saveCarDecision(
      id: 'c-1',
      status: CarListingStatus.rejected,
      notes: 'Blurry plate',
    );
    final cars = await dataSource.getCarListings();
    expect(cars.first.status, CarListingStatus.rejected);
    final d = await dataSource.getCarListing('c-1');
    expect(d.status, CarListingStatus.rejected);
    expect(d.adminNotes, 'Blurry plate');
  });

  test('an unknown car throws', () {
    expect(
      () => dataSource.getCarListing('nope'),
      throwsA(isA<ServerException>()),
    );
  });
}
