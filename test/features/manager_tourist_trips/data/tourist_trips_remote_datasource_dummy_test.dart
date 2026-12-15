import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/data/datasources/tourist_trips_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late TouristTripsRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = TouristTripsRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('the directory matches the design', () async {
    final o = await dataSource.getPlaces();
    expect(o.places, hasLength(3));
    expect(o.countries, hasLength(4));
    expect(o.featuredCount, 3);
    expect(o.freeEntryCount, 0);
    expect(o.placesIn('Tanzania'), 0);
    final giza = await dataSource.getPlace('tp-1');
    expect(giza.rating, 4.8);
    expect(giza.amenities, hasLength(4));
  });

  test('the first inquiry adds up to its total', () async {
    final d = await dataSource.getInquiry('ti-1');
    final i = d.inquiry;
    expect(i.reference, 'TRIP-FSQIXTJBH6');
    expect(d.travellers, hasLength(4));
    // 4 tickets at $12 plus the add-ons.
    expect(
      i.visitors * 12 + i.addOns.fold<num>(0, (sum, a) => sum + a.price),
      i.totalAmount,
    );
  });

  test('changes stick until restart, unknown ids throw', () async {
    await dataSource.setPlaceActive('tp-2', isActive: true);
    expect((await dataSource.getPlace('tp-2')).place.isActive, isTrue);
    await dataSource.updateInquiryStatus('ti-3', TourInquiryStatus.confirmed);
    expect(
      (await dataSource.getInquiry('ti-3')).inquiry.status,
      TourInquiryStatus.confirmed,
    );
    await dataSource.deleteInquiry('ti-3');
    expect(await dataSource.getInquiries(), hasLength(2));
    expect(
      () => dataSource.deletePlace('nope'),
      throwsA(isA<ServerException>()),
    );
  });
}
