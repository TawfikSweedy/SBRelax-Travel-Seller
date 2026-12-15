import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/data/datasources/flight_bookings_remote_datasource.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late FlightBookingsRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = FlightBookingsRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('the overview matches the design', () async {
    final o = await dataSource.getFlightBookings();
    expect(o.totalBookings, 14);
    expect(o.revenue, 916.81);
    expect(
      o.bookings.take(3).map((b) => b.pnr),
      ['SBT7QK', 'SBT2LM', 'SBT9XA'],
    );
  });

  test('SBT7QK fares add up to what the customer paid', () async {
    final d = await dataSource.getFlightBooking('fb-1');
    expect(d.ticketId, '1b4c8464');
    expect(d.baseFare, 116.99);
    expect(d.taxesAndFees, 20.64);
    expect(d.totalPaid, 137.63);
    expect(d.arrivalAt, DateTime(2026, 12, 18, 19));
    expect(d.durationMinutes, 225);
  });

  test('an unknown booking throws', () {
    expect(
      () => dataSource.getFlightBooking('nope'),
      throwsA(isA<ServerException>()),
    );
  });
}
