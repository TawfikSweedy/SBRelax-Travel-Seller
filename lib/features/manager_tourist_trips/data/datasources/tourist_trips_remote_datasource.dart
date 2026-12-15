import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/data/models/tourist_trips_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';

abstract class TouristTripsRemoteDataSource {
  Future<TouristPlacesOverviewEntity> getPlaces();

  Future<TouristPlaceDetailsEntity> getPlace(String id);

  Future<void> setPlaceActive(String id, {required bool isActive});

  Future<void> deletePlace(String id);

  Future<List<TourInquiryEntity>> getInquiries();

  Future<TourInquiryDetailsEntity> getInquiry(String id);

  Future<void> updateInquiryStatus(String id, TourInquiryStatus status);

  Future<void> deleteInquiry(String id);
}

class TouristTripsRemoteDataSourceImpl implements TouristTripsRemoteDataSource {
  TouristTripsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the tourist trips APIs are
  // ready.
  static final _DummyTouristTrips _dummy = _DummyTouristTrips();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  dynamic _data(dynamic body) =>
      body is Map<String, dynamic> ? body['data'] : null;

  Map<String, dynamic> _object(dynamic body) {
    final data = _data(body);
    return data is Map<String, dynamic> ? data : const <String, dynamic>{};
  }

  @override
  Future<TouristPlacesOverviewEntity> getPlaces() async {
    if (await _isDummy()) return _dummy.overview();
    final response = await dioClient.get(ApiEndpoints.managerTouristPlaces);
    return TouristPlacesOverviewModel.fromJson(_object(response.data));
  }

  @override
  Future<TouristPlaceDetailsEntity> getPlace(String id) async {
    if (await _isDummy()) return _dummy.place(id);
    final response = await dioClient.get(ApiEndpoints.managerTouristPlace(id));
    return TouristPlaceDetailsModel.fromJson(_object(response.data));
  }

  @override
  Future<void> setPlaceActive(String id, {required bool isActive}) async {
    if (await _isDummy()) return _dummy.setPlaceActive(id, isActive: isActive);
    await dioClient.patch(
      ApiEndpoints.managerTouristPlaceStatus(id),
      data: <String, dynamic>{'is_active': isActive},
    );
  }

  @override
  Future<void> deletePlace(String id) async {
    if (await _isDummy()) return _dummy.deletePlace(id);
    await dioClient.delete(ApiEndpoints.managerTouristPlace(id));
  }

  @override
  Future<List<TourInquiryEntity>> getInquiries() async {
    if (await _isDummy()) return _dummy.inquiries();
    final response = await dioClient.get(ApiEndpoints.managerTourInquiries);
    return tourInquiriesFromJson(_data(response.data));
  }

  @override
  Future<TourInquiryDetailsEntity> getInquiry(String id) async {
    if (await _isDummy()) return _dummy.inquiry(id);
    final response = await dioClient.get(ApiEndpoints.managerTourInquiry(id));
    return TourInquiryDetailsModel.fromJson(_object(response.data));
  }

  @override
  Future<void> updateInquiryStatus(String id, TourInquiryStatus status) async {
    if (await _isDummy()) return _dummy.updateInquiryStatus(id, status);
    await dioClient.patch(
      ApiEndpoints.managerTourInquiryStatus(id),
      data: <String, dynamic>{'status': inquiryStatusToJson(status)},
    );
  }

  @override
  Future<void> deleteInquiry(String id) async {
    if (await _isDummy()) return _dummy.deleteInquiry(id);
    await dioClient.delete(ApiEndpoints.managerTourInquiry(id));
  }
}

/// In-memory directory and inquiries: changes last until the app restarts.
class _DummyTouristTrips {
  _DummyTouristTrips();

  static const List<String> _countries = <String>[
    'Egypt',
    'Saudi Arabia',
    'Turkey',
    'Tanzania',
  ];

  final List<TouristPlaceDetailsEntity> _places = <TouristPlaceDetailsEntity>[
    const TouristPlaceDetailsEntity(
      place: TouristPlaceEntity(
        id: 'tp-1',
        name: 'Giza Great Pyramids & Sphinx',
        localName: 'أهرامات الجيزة الكبرى وأبو الهول',
        country: 'Egypt',
        city: 'Giza / Cairo',
        category: TouristPlaceCategory.historical,
        ticketPrice: 12,
        currency: 'USD',
        visitingHours: '08:00 AM - 05:00 PM',
        duration: '3-4 hours',
        isActive: true,
        isFeatured: true,
        imageUrl: AssetPaths.hotelSample1,
      ),
      description: 'The last remaining wonder of the ancient world, standing '
          'proudly on the Giza plateau overlooking Cairo.',
      address: 'Al Haram, Giza Governorate, Egypt',
      bestTimeToVisit: 'Morning / Winter',
      amenities: <String>[
        'ركوب الجمال والخيول',
        'عرض الصوت والضوء ليلاً',
        'متحف مركب خوفو',
        'مرشد سياحي متعدد اللغات',
      ],
      rating: 4.8,
      reviewsCount: 840,
      latitude: 29.9792,
      longitude: 31.1342,
    ),
    const TouristPlaceDetailsEntity(
      place: TouristPlaceEntity(
        id: 'tp-2',
        name: 'Cappadocia Hot Air Balloon Valley',
        localName: 'وادي كابادوكيا والمناطيد الهوائية',
        country: 'Turkey',
        city: 'Nevsehir / Goreme',
        category: TouristPlaceCategory.nature,
        ticketPrice: 150,
        currency: 'USD',
        visitingHours: '05:30 AM - 09:00 AM (Sunrise)',
        duration: '3 hours',
        isActive: false,
        isFeatured: true,
        imageUrl: AssetPaths.hotelSample2,
      ),
      description: 'Fairy chimneys and hundreds of balloons rising over the '
          'valleys of Goreme at sunrise.',
      address: 'Goreme, Nevsehir Province, Turkey',
      bestTimeToVisit: 'Sunrise / Spring',
      amenities: <String>['رحلة منطاد عند الشروق', 'نقل من الفندق'],
      rating: 4.9,
      reviewsCount: 1260,
      latitude: 38.6431,
      longitude: 34.8289,
    ),
    const TouristPlaceDetailsEntity(
      place: TouristPlaceEntity(
        id: 'tp-3',
        name: 'Al-Ula Historic Oasis & Hegra',
        localName: 'واحة العلا التاريخية والحجر',
        country: 'Saudi Arabia',
        city: 'Al-Ula',
        category: TouristPlaceCategory.mainAttraction,
        ticketPrice: 25,
        currency: 'USD',
        visitingHours: '08:00 AM - 06:00 PM',
        duration: '4-5 hours',
        isActive: true,
        isFeatured: true,
        imageUrl: AssetPaths.hotelSample3,
      ),
      description: 'Nabataean tombs carved into sandstone and a palm oasis '
          'in the heart of the desert.',
      address: 'Al-Ula, Madinah Province, Saudi Arabia',
      bestTimeToVisit: 'Afternoon / Winter',
      amenities: <String>['جولات بالدفع الرباعي', 'مرشد سياحي'],
      rating: 4.7,
      reviewsCount: 512,
      latitude: 26.7921,
      longitude: 37.9533,
    ),
  ];

  final List<TourInquiryDetailsEntity> _inquiries = <TourInquiryDetailsEntity>[
    TourInquiryDetailsEntity(
      inquiry: TourInquiryEntity(
        id: 'ti-1',
        reference: 'TRIP-FSQIXTJBH6',
        source: 'MOBILE',
        submittedAt: DateTime(2026, 12, 9, 1, 55),
        status: TourInquiryStatus.pending,
        customerName: 'Laura Smith',
        customerPhone: '+44 7700 900123',
        customerEmail: 'laura.s@mail.com',
        attractionName: 'Giza Great Pyramids & Sphinx',
        country: 'Egypt',
        city: 'Giza',
        departureDate: DateTime(2026, 12, 22),
        visitors: 4,
        addOns: const <TourAddOnEntity>[
          TourAddOnEntity(name: 'Buffet Lunch', price: 15),
          TourAddOnEntity(name: 'Land Travel (Tourist Coach)', price: 10),
        ],
        totalAmount: 73,
        currency: 'USD',
      ),
      travellers: const <TravellerEntity>[
        TravellerEntity(
          fullName: 'Laura Smith',
          type: TravellerType.adult,
          documentType: 'PASSPORT',
        ),
        TravellerEntity(
          fullName: 'James Smith',
          type: TravellerType.adult,
          documentType: 'PASSPORT',
        ),
        TravellerEntity(
          fullName: 'Emma Smith',
          type: TravellerType.adult,
          documentType: 'PASSPORT',
        ),
        TravellerEntity(
          fullName: 'Noah Smith',
          type: TravellerType.adult,
          documentType: 'PASSPORT',
        ),
      ],
      notes: 'We would like an English-speaking guide and hotel pick-up if '
          'possible.',
    ),
    TourInquiryDetailsEntity(
      inquiry: TourInquiryEntity(
        id: 'ti-2',
        reference: 'TRIP-5HO8JNMXBB',
        source: 'WEB',
        submittedAt: DateTime(2026, 12, 8, 0, 59),
        status: TourInquiryStatus.pending,
        customerName: 'Ahmed Faisal',
        customerPhone: '+966 55 000 1122',
        customerEmail: 'ahmed.f@mail.com',
        attractionName: 'Al-Ula Historic Oasis & Hegra',
        country: 'Saudi Arabia',
        city: 'Al-Ula',
        departureDate: DateTime(2026, 12, 27),
        visitors: 2,
        addOns: const <TourAddOnEntity>[],
        totalAmount: 50,
        currency: 'USD',
      ),
      travellers: const <TravellerEntity>[
        TravellerEntity(
          fullName: 'Ahmed Faisal',
          type: TravellerType.adult,
          documentType: 'NATIONAL ID',
        ),
        TravellerEntity(
          fullName: 'Sara Faisal',
          type: TravellerType.adult,
          documentType: 'NATIONAL ID',
        ),
      ],
    ),
    TourInquiryDetailsEntity(
      inquiry: TourInquiryEntity(
        id: 'ti-3',
        reference: 'TRIP-K2Q7RMWZ4D',
        source: 'WEB',
        submittedAt: DateTime(2026, 12, 7, 18, 20),
        status: TourInquiryStatus.pending,
        customerName: 'Grace Uwase',
        customerPhone: '+250 788 123 456',
        customerEmail: 'grace.u@mail.com',
        attractionName: 'Cappadocia Hot Air Balloon Valley',
        country: 'Turkey',
        city: 'Goreme',
        departureDate: DateTime(2027, 1, 5),
        visitors: 2,
        addOns: const <TourAddOnEntity>[
          TourAddOnEntity(name: 'Hotel Pick-up', price: 20),
        ],
        totalAmount: 320,
        currency: 'USD',
      ),
      travellers: const <TravellerEntity>[
        TravellerEntity(
          fullName: 'Grace Uwase',
          type: TravellerType.adult,
          documentType: 'PASSPORT',
        ),
        TravellerEntity(
          fullName: 'Eric Uwase',
          type: TravellerType.child,
          documentType: 'PASSPORT',
        ),
      ],
      notes: 'Is the balloon ride suitable for a 9-year-old?',
    ),
  ];

  TouristPlacesOverviewEntity overview() => TouristPlacesOverviewEntity(
        places: _places.map((p) => p.place).toList(),
        countries: _countries,
      );

  int _placeIndex(String id) {
    final index = _places.indexWhere((p) => p.place.id == id);
    if (index < 0) {
      throw const ServerException(message: 'Tourist place not found.');
    }
    return index;
  }

  TouristPlaceDetailsEntity place(String id) => _places[_placeIndex(id)];

  void setPlaceActive(String id, {required bool isActive}) {
    final index = _placeIndex(id);
    final d = _places[index];
    _places[index] = TouristPlaceDetailsEntity(
      place: d.place.copyWith(isActive: isActive),
      description: d.description,
      address: d.address,
      bestTimeToVisit: d.bestTimeToVisit,
      amenities: d.amenities,
      rating: d.rating,
      reviewsCount: d.reviewsCount,
      latitude: d.latitude,
      longitude: d.longitude,
    );
  }

  void deletePlace(String id) => _places.removeAt(_placeIndex(id));

  List<TourInquiryEntity> inquiries() =>
      _inquiries.map((i) => i.inquiry).toList();

  int _inquiryIndex(String id) {
    final index = _inquiries.indexWhere((i) => i.inquiry.id == id);
    if (index < 0) {
      throw const ServerException(message: 'Tour inquiry not found.');
    }
    return index;
  }

  TourInquiryDetailsEntity inquiry(String id) => _inquiries[_inquiryIndex(id)];

  void updateInquiryStatus(String id, TourInquiryStatus status) {
    final index = _inquiryIndex(id);
    final d = _inquiries[index];
    _inquiries[index] = TourInquiryDetailsEntity(
      inquiry: d.inquiry.copyWith(status: status),
      travellers: d.travellers,
      notes: d.notes,
    );
  }

  void deleteInquiry(String id) => _inquiries.removeAt(_inquiryIndex(id));
}
