import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/data/models/car_listings_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/entities/car_listing_entities.dart';

abstract class CarListingsRemoteDataSource {
  Future<List<CarListingModel>> getCarListings();

  Future<CarListingDetailsModel> getCarListing(String id);

  Future<void> saveCarDecision({
    required String id,
    required CarListingStatus status,
    required String notes,
  });
}

class CarListingsRemoteDataSourceImpl implements CarListingsRemoteDataSource {
  CarListingsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the car listings APIs are ready.
  final _DummyCarListings _dummy = _DummyCarListings();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  dynamic _data(dynamic body) =>
      body is Map<String, dynamic> ? body['data'] : null;

  @override
  Future<List<CarListingModel>> getCarListings() async {
    if (await _isDummy()) return _dummy.listings();
    final response = await dioClient.get(ApiEndpoints.managerCarListings);
    return carListingsFromJson(_data(response.data));
  }

  @override
  Future<CarListingDetailsModel> getCarListing(String id) async {
    if (await _isDummy()) return _dummy.details(id);
    final response = await dioClient.get(ApiEndpoints.managerCarListing(id));
    final data = _data(response.data);
    return CarListingDetailsModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  @override
  Future<void> saveCarDecision({
    required String id,
    required CarListingStatus status,
    required String notes,
  }) async {
    if (await _isDummy()) return _dummy.saveDecision(id, status, notes);
    await dioClient.post(
      ApiEndpoints.managerCarListingDecision(id),
      data: <String, dynamic>{
        'status': carStatusToJson(status),
        'notes': notes,
      },
    );
  }
}

/// In-memory cars so decisions show up until restart.
class _DummyCarListings {
  final Map<String, CarListingModel> _cars = <String, CarListingModel>{
    for (final c in <CarListingModel>[
      CarListingModel(
        id: 'c-1',
        reference: 'SBC-4E17F8C08529',
        title: 'Toyota Prado 2025',
        imageUrl: AssetPaths.carSample1,
        agentCompany: 'Blue Nile Rentals',
        agentEmail: 'info@bluenile.rw',
        city: 'Kigali',
        country: 'Rwanda',
        dailyPrice: 90,
        currency: 'USD',
        submittedAt: DateTime(2026, 12, 9, 11, 20),
        status: CarListingStatus.submitted,
      ),
      CarListingModel(
        id: 'c-2',
        reference: 'SBC-0F44AB19E7C2',
        title: 'Hyundai Elantra 2022',
        imageUrl: AssetPaths.carSample2,
        agentCompany: 'Hhunters Travel',
        agentEmail: 'yousef@hhunters.ai',
        city: 'Amman',
        country: 'Jordan',
        dailyPrice: 40,
        currency: 'USD',
        submittedAt: DateTime(2026, 12, 6, 9, 45),
        status: CarListingStatus.underReview,
      ),
      CarListingModel(
        id: 'c-3',
        reference: 'SBC-A82A32745AC3',
        title: 'Mercedes-Benz E-Class 2026',
        imageUrl: AssetPaths.carSample3,
        agentCompany: 'Kilima Travel',
        agentEmail: 'neema@kilimatravel.co.tz',
        city: 'Zanzibar',
        country: 'Tanzania',
        dailyPrice: 500,
        currency: 'USD',
        submittedAt: DateTime(2026, 10, 11, 15, 10),
        status: CarListingStatus.approved,
      ),
      CarListingModel(
        id: 'c-4',
        reference: 'SBC-7B90D1E45F02',
        title: 'Nissan Patrol 2023',
        imageUrl: AssetPaths.carSample4,
        agentCompany: 'Safari Line Tours',
        agentEmail: 'info@safariline.co.tz',
        city: 'Arusha',
        country: 'Tanzania',
        dailyPrice: 120,
        currency: 'USD',
        submittedAt: DateTime(2026, 9, 28, 13),
        status: CarListingStatus.rejected,
      ),
      CarListingModel(
        id: 'c-5',
        reference: 'SBC-3C51E8A0B7D4',
        title: 'Kia Sportage 2021',
        imageUrl: AssetPaths.carGallery2,
        agentCompany: 'Blue Nile Rentals',
        agentEmail: 'info@bluenile.rw',
        city: 'Kigali',
        country: 'Rwanda',
        dailyPrice: 55,
        currency: 'USD',
        submittedAt: DateTime(2026, 8, 14, 10, 30),
        status: CarListingStatus.archived,
      ),
    ])
      c.id: c,
  };

  final Map<String, String> _notes = <String, String>{};

  CarListingModel _car(String id) =>
      _cars[id] ??
      (throw const ServerException(message: 'Car listing not found.'));

  List<CarListingModel> listings() => _cars.values.toList();

  CarListingDetailsModel details(String id) {
    final c = _car(id);
    final isPrado = id == 'c-1';
    return CarListingDetailsModel(
      id: c.id,
      reference: c.reference,
      title: c.title,
      status: c.status,
      images: <String>[
        c.imageUrl,
        for (var i = 0; i < 9; i++)
          <String>[
            AssetPaths.carGallery1,
            AssetPaths.carGallery2,
            AssetPaths.carGallery3,
            AssetPaths.carGallery4,
          ][i % 4],
      ],
      vin: isPrado
          ? 'JTEBU3FJ5PK210448'
          : 'KMHD84LF${c.reference.substring(4, 13)}',
      plate: isPrado ? 'RAD 412 C' : 'T 518 DKL',
      transmission: 'AUTOMATIC',
      drive: isPrado ? '4WD' : '2WD',
      seats: isPrado ? 7 : 5,
      doors: isPrado ? 5 : 4,
      fuel: isPrado ? 'Diesel' : 'Petrol',
      agent: CarAgentContactModel(
        company: c.agentCompany,
        name: isPrado ? 'Eric Habimana' : 'Agent Contact',
        email: c.agentEmail,
        phone: isPrado ? '+250 788 333 444' : '+255 712 000 333',
        location:
            isPrado ? 'KN 5 Rd, Kigali, Rwanda' : '${c.city}, ${c.country}',
      ),
      dailyPrice: c.dailyPrice,
      currency: c.currency,
      weeklyDiscountPercent: 10,
      monthlyDiscountPercent: 20,
      deposit: c.dailyPrice * 10 ~/ 3,
      mileage: 'UNLIMITED',
      registrationExpiry: DateTime(2027, 11, 11),
      insuranceType: 'COMPREHENSIVE',
      insuranceCompany: 'Radiant Insurance',
      insuranceExpiry: DateTime(2027, 10, 11),
      documents: const <CarDocumentModel>[
        CarDocumentModel(name: 'REGISTRATION FRONT', sizeKb: 76),
        CarDocumentModel(name: 'REGISTRATION BACK', sizeKb: 72),
        CarDocumentModel(name: 'INSURANCE', sizeKb: 53),
      ],
      description: isPrado
          ? 'Clean, well-maintained SUV, ideal for family trips and safari '
              'roads.'
          : 'Well-kept car, serviced regularly and ready for city trips.',
      features: const <String>[
        'Bluetooth',
        'Air Conditioning',
        'Apple CarPlay',
        'GPS',
        'Parking Sensors',
        'Cruise Control',
        'Child Seat',
        '360 Camera',
        'Leather Seats',
        'Keyless Entry',
      ],
      adminNotes: _notes[id] ?? '',
    );
  }

  void saveDecision(String id, CarListingStatus status, String notes) {
    _cars[id] = _car(id).copyWith(status: status);
    _notes[id] = notes;
  }
}
