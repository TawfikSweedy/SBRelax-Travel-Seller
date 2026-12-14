import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/requests/data/models/request_models.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/hotel_booking_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';

abstract class RequestsRemoteDataSource {
  Future<List<SellerRequest>> getHotelRequests();

  Future<List<SellerRequest>> getCarRequests();

  Future<void> acceptRequest(SellerRequest request, {String? note});

  Future<void> rejectRequest(
    SellerRequest request, {
    required String reasonId,
    String? message,
  });
}

class RequestsRemoteDataSourceImpl implements RequestsRemoteDataSource {
  RequestsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now;

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;
  final DateTime Function() _now;

  // TODO(backend): remove dummy data when the requests APIs are ready.
  List<SellerRequest>? _dummyHotel;
  List<SellerRequest>? _dummyCar;

  Future<bool> _isDummySession() async {
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    return token == 'dummy_access_token';
  }

  @override
  Future<List<SellerRequest>> getHotelRequests() async {
    if (await _isDummySession()) {
      return List<SellerRequest>.of(_dummyHotel ??= _initialHotelRequests());
    }
    return await _list(
      ApiEndpoints.hotelRequests,
      HotelBookingRequestModel.fromJson,
    );
  }

  @override
  Future<List<SellerRequest>> getCarRequests() async {
    if (await _isDummySession()) {
      return List<SellerRequest>.of(_dummyCar ??= _initialCarRequests());
    }
    return await _list(
      ApiEndpoints.carRequests,
      CarRentalRequestModel.fromJson,
    );
  }

  Future<List<SellerRequest>> _list(
    String path,
    SellerRequest Function(Map<String, dynamic> json) parse,
  ) async {
    final response = await dioClient.get(path);
    final data = response.data is Map<String, dynamic>
        ? response.data['data'] as List?
        : null;
    return (data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(parse)
        .toList();
  }

  @override
  Future<void> acceptRequest(SellerRequest request, {String? note}) async {
    if (await _isDummySession()) {
      _replace(request.withStatus(RequestStatus.confirmed, at: _now()));
      return;
    }
    await dioClient.post(
      request.kind == RequestKind.hotel
          ? ApiEndpoints.acceptHotelRequest(request.id)
          : ApiEndpoints.acceptCarRequest(request.id),
      data: <String, dynamic>{
        if (note != null && note.isNotEmpty) 'note': note,
      },
    );
  }

  @override
  Future<void> rejectRequest(
    SellerRequest request, {
    required String reasonId,
    String? message,
  }) async {
    if (await _isDummySession()) {
      _replace(request.withStatus(RequestStatus.rejected, at: _now()));
      return;
    }
    await dioClient.post(
      request.kind == RequestKind.hotel
          ? ApiEndpoints.rejectHotelRequest(request.id)
          : ApiEndpoints.rejectCarRequest(request.id),
      data: <String, dynamic>{
        'reason': reasonId,
        if (message != null && message.isNotEmpty) 'message': message,
      },
    );
  }

  void _replace(SellerRequest updated) {
    List<SellerRequest> swap(List<SellerRequest> list) =>
        list.map((r) => r.id == updated.id ? updated : r).toList();
    if (updated.kind == RequestKind.hotel) {
      _dummyHotel = swap(_dummyHotel ?? _initialHotelRequests());
    } else {
      _dummyCar = swap(_dummyCar ?? _initialCarRequests());
    }
  }

  DateTime _day(int offset, {int hour = 14}) {
    final now = _now();
    return DateTime(now.year, now.month, now.day + offset, hour);
  }

  List<SellerRequest> _initialHotelRequests() {
    final now = _now();
    return <SellerRequest>[
      HotelBookingRequest(
        id: 'h1',
        reference: 'BK-20931',
        status: RequestStatus.pending,
        customer: const RequestCustomer(
          name: 'Ahmed Al-Harthy',
          phone: '+968 9123 4567',
          email: 'ahmed.h@mail.com',
          nationality: 'Oman',
        ),
        receivedAt: now.subtract(const Duration(minutes: 10)),
        startDate: _day(2),
        endDate: _day(5, hour: 12),
        totalUsd: 360,
        listingName: 'Intercontinental Amman',
        listingLocation: 'Amman · Jordan',
        listingImage: AssetPaths.hotelSample1,
        roomType: '1 King Bed',
        adults: 2,
        pricePerNightUsd: 120,
        specialRequests: 'Late check-in around 11 PM, please. Non-smoking '
            'room with city view if possible.',
      ),
      HotelBookingRequest(
        id: 'h2',
        reference: 'BK-20927',
        status: RequestStatus.contacted,
        customer: const RequestCustomer(
          name: 'Sara Mohamed',
          phone: '+20 100 234 5678',
          email: 'sara.m@mail.com',
          nationality: 'Egypt',
        ),
        receivedAt: now.subtract(const Duration(hours: 2)),
        contactedAt: now.subtract(const Duration(hours: 1)),
        startDate: _day(4),
        endDate: _day(8, hour: 12),
        totalUsd: 1280,
        listingName: 'Soneva Jani Resort',
        listingLocation: 'Noonu Atoll · Maldives',
        listingImage: AssetPaths.hotelSample2,
        roomType: 'Family Suite',
        adults: 2,
        children: 2,
        pricePerNightUsd: 320,
      ),
      HotelBookingRequest(
        id: 'h3',
        reference: 'BK-20911',
        status: RequestStatus.confirmed,
        customer: const RequestCustomer(
          name: 'John Mugisha',
          phone: '+250 788 123 456',
          email: 'john.m@mail.com',
          nationality: 'Rwanda',
        ),
        receivedAt: now.subtract(const Duration(days: 1, hours: 3)),
        contactedAt: now.subtract(const Duration(days: 1, hours: 2)),
        respondedAt: now.subtract(const Duration(days: 1)),
        startDate: _day(22),
        endDate: _day(24, hour: 12),
        totalUsd: 240,
        listingName: 'Intercontinental Amman',
        listingLocation: 'Amman · Jordan',
        listingImage: AssetPaths.hotelSample1,
        roomType: '2 Single Beds',
        pricePerNightUsd: 120,
      ),
      HotelBookingRequest(
        id: 'h4',
        reference: 'BK-20890',
        status: RequestStatus.rejected,
        customer: const RequestCustomer(
          name: 'Omar Khalid',
          phone: '+962 79 555 0101',
          email: 'omar.k@mail.com',
          nationality: 'Jordan',
        ),
        receivedAt: now.subtract(const Duration(days: 2, hours: 5)),
        respondedAt: now.subtract(const Duration(days: 2)),
        startDate: _day(6),
        endDate: _day(8, hour: 12),
        totalUsd: 300,
        listingName: 'Kigali Marriott Hotel',
        listingLocation: 'Kigali · Rwanda',
        listingImage: AssetPaths.hotelSample3,
        roomType: 'Deluxe Room',
        adults: 2,
        pricePerNightUsd: 150,
      ),
      HotelBookingRequest(
        id: 'h5',
        reference: 'BK-20852',
        status: RequestStatus.completed,
        customer: const RequestCustomer(
          name: 'Fatma Yusuf',
          phone: '+249 91 234 5678',
          email: 'fatma.y@mail.com',
          nationality: 'Sudan',
        ),
        receivedAt: now.subtract(const Duration(days: 12)),
        contactedAt: now.subtract(const Duration(days: 12, hours: -2)),
        respondedAt: now.subtract(const Duration(days: 11)),
        completedAt: now.subtract(const Duration(days: 2)),
        startDate: _day(-5),
        endDate: _day(-2, hour: 12),
        totalUsd: 450,
        listingName: 'Soneva Jani Resort',
        listingLocation: 'Noonu Atoll · Maldives',
        listingImage: AssetPaths.hotelSample2,
        roomType: 'Deluxe Room',
        adults: 2,
        pricePerNightUsd: 150,
      ),
    ];
  }

  List<SellerRequest> _initialCarRequests() {
    final now = _now();
    return <SellerRequest>[
      CarRentalRequest(
        id: 'c1',
        reference: 'CR-10422',
        status: RequestStatus.pending,
        customer: const RequestCustomer(
          name: 'Khalid Al-Balushi',
          phone: '+968 9988 1122',
          email: 'khalid.b@mail.com',
          age: 34,
        ),
        receivedAt: now.subtract(const Duration(minutes: 25)),
        startDate: _day(0, hour: 10),
        endDate: _day(3, hour: 10),
        totalUsd: 285,
        listingName: 'Toyota Land Cruiser 2023',
        listingLocation: 'Muscat · Oman',
        listingImage: AssetPaths.carSample1,
        category: 'SUV',
        specsSummary: 'Automatic · 7 Seats · Petrol',
        handover: CarHandover.airport,
        pickupLocation: 'Muscat Int. Airport',
        pricePerDayUsd: 95,
        depositUsd: 200,
        documents: const <CustomerDocument>[
          CustomerDocument(
            name: 'Driving License',
            url: 'https://example.com/docs/license.pdf',
            sizeBytes: 1258291,
            isVerified: true,
          ),
          CustomerDocument(
            name: 'Passport / National ID',
            url: 'https://example.com/docs/passport.jpg',
            sizeBytes: 880640,
            isVerified: true,
          ),
          CustomerDocument(
            name: 'International Permit',
            url: 'https://example.com/docs/permit.pdf',
            sizeBytes: 655360,
          ),
        ],
      ),
      CarRentalRequest(
        id: 'c2',
        reference: 'CR-10418',
        status: RequestStatus.underReview,
        customer: const RequestCustomer(
          name: 'Lina Haddad',
          phone: '+962 79 777 3344',
          email: 'lina.h@mail.com',
          age: 29,
        ),
        receivedAt: now.subtract(const Duration(hours: 3)),
        startDate: _day(6, hour: 9),
        endDate: _day(13, hour: 9),
        totalUsd: 280,
        listingName: 'Hyundai Elantra 2022',
        listingLocation: 'Amman · Jordan',
        listingImage: AssetPaths.carSample2,
        category: 'Sedan',
        specsSummary: 'Automatic · 5 Seats · Petrol',
        handover: CarHandover.delivery,
        pickupLocation: 'Grand Hyatt Amman',
        pricePerDayUsd: 40,
        documents: const <CustomerDocument>[
          CustomerDocument(
            name: 'Driving License',
            url: 'https://example.com/docs/license-2.pdf',
            sizeBytes: 942080,
            isVerified: true,
          ),
        ],
      ),
      CarRentalRequest(
        id: 'c3',
        reference: 'CR-10401',
        status: RequestStatus.confirmed,
        customer: const RequestCustomer(
          name: 'Peter Nkurunziza',
          phone: '+257 79 123 456',
          email: 'peter.n@mail.com',
          age: 41,
        ),
        receivedAt: now.subtract(const Duration(days: 1, hours: 2)),
        respondedAt: now.subtract(const Duration(days: 1)),
        startDate: _day(19, hour: 10),
        endDate: _day(21, hour: 10),
        totalUsd: 190,
        listingName: 'Toyota Land Cruiser 2023',
        listingLocation: 'Muscat · Oman',
        listingImage: AssetPaths.carSample1,
        category: 'SUV',
        specsSummary: 'Automatic · 7 Seats · Petrol',
        handover: CarHandover.branch,
        pickupLocation: 'Al Khuwair Branch',
        withDriver: true,
        pricePerDayUsd: 95,
        depositUsd: 200,
      ),
      CarRentalRequest(
        id: 'c4',
        reference: 'CR-10388',
        status: RequestStatus.completed,
        customer: const RequestCustomer(
          name: 'Grace Uwase',
          phone: '+250 788 654 321',
          email: 'grace.u@mail.com',
          age: 27,
        ),
        receivedAt: now.subtract(const Duration(days: 9)),
        respondedAt: now.subtract(const Duration(days: 9)),
        startDate: _day(-7, hour: 10),
        endDate: _day(-3, hour: 10),
        totalUsd: 220,
        listingName: 'Kia Sportage 2021',
        listingLocation: 'Kigali · Rwanda',
        listingImage: AssetPaths.carSample3,
        category: 'SUV',
        specsSummary: 'Manual · 5 Seats · Diesel',
        handover: CarHandover.branch,
        pickupLocation: 'KN 5 Rd Branch',
        pricePerDayUsd: 55,
      ),
    ];
  }
}
