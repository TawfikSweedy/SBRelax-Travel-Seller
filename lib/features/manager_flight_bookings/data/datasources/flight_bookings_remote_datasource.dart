import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/data/models/flight_bookings_models.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';

abstract class FlightBookingsRemoteDataSource {
  Future<FlightBookingsOverviewModel> getFlightBookings();

  Future<FlightBookingDetailsModel> getFlightBooking(String id);
}

class FlightBookingsRemoteDataSourceImpl
    implements FlightBookingsRemoteDataSource {
  FlightBookingsRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the flight bookings APIs are
  // ready.
  static const _DummyFlightBookings _dummy = _DummyFlightBookings();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  Map<String, dynamic> _data(dynamic body) {
    final data = body is Map<String, dynamic> ? body['data'] : null;
    return data is Map<String, dynamic> ? data : const <String, dynamic>{};
  }

  @override
  Future<FlightBookingsOverviewModel> getFlightBookings() async {
    if (await _isDummy()) return _dummy.overview();
    final response = await dioClient.get(ApiEndpoints.managerFlightBookings);
    return FlightBookingsOverviewModel.fromJson(_data(response.data));
  }

  @override
  Future<FlightBookingDetailsModel> getFlightBooking(String id) async {
    if (await _isDummy()) return _dummy.details(id);
    final response = await dioClient.get(ApiEndpoints.managerFlightBooking(id));
    return FlightBookingDetailsModel.fromJson(_data(response.data));
  }
}

class _DummyFlightBookings {
  const _DummyFlightBookings();

  static const List<FlightBookingModel> _bookings = <FlightBookingModel>[
    FlightBookingModel(
      id: 'fb-1',
      pnr: 'SBT7QK',
      customerName: 'Ali Nasser',
      customerEmail: 'ali.n@mail.com',
      eTicketNumber: '176-2401188822',
      flightNumber: 'ZZ-4029-XRFTOV',
      origin: 'AUH',
      destination: 'CAI',
      paymentStatus: 'PAID',
      totalAmount: 137.63,
      currency: 'USD',
      status: FlightBookingStatus.confirmed,
    ),
    FlightBookingModel(
      id: 'fb-2',
      pnr: 'SBT2LM',
      customerName: 'Grace Uwase',
      customerEmail: 'grace.u@mail.com',
      flightNumber: 'ZZ-3551-QAYNCF',
      origin: 'KGL',
      destination: 'MCT',
      paymentStatus: 'PENDING',
      totalAmount: 209.10,
      currency: 'USD',
      status: FlightBookingStatus.pending,
    ),
    FlightBookingModel(
      id: 'fb-3',
      pnr: 'SBT9XA',
      customerName: 'Hassan Omar',
      customerEmail: 'hassan.o@mail.com',
      flightNumber: 'SV-0312-NS6NJE',
      origin: 'CAI',
      destination: 'AUH',
      paymentStatus: 'FAILED',
      totalAmount: 242.34,
      currency: 'USD',
      status: FlightBookingStatus.expired,
    ),
    FlightBookingModel(
      id: 'fb-4',
      pnr: 'SBT4RC',
      customerName: 'Amina Juma',
      customerEmail: 'amina.j@mail.com',
      eTicketNumber: '176-2401190415',
      flightNumber: 'ZZ-1187-PLWQRD',
      origin: 'DAR',
      destination: 'DXB',
      paymentStatus: 'PAID',
      totalAmount: 318.40,
      currency: 'USD',
      status: FlightBookingStatus.confirmed,
    ),
  ];

  static const FlightAirportModel _auh = FlightAirportModel(
    code: 'AUH',
    name: 'Abu Dhabi International Airport',
    city: 'Abu Dhabi',
  );

  static const Map<String, FlightAirportModel> _airports =
      <String, FlightAirportModel>{
    'AUH': _auh,
    'CAI': FlightAirportModel(
      code: 'CAI',
      name: 'Cairo International Airport',
      city: 'Cairo',
    ),
    'KGL': FlightAirportModel(
      code: 'KGL',
      name: 'Kigali International Airport',
      city: 'Kigali',
    ),
    'MCT': FlightAirportModel(
      code: 'MCT',
      name: 'Muscat International Airport',
      city: 'Muscat',
    ),
    'DAR': FlightAirportModel(
      code: 'DAR',
      name: 'Julius Nyerere International Airport',
      city: 'Dar es Salaam',
    ),
    'DXB': FlightAirportModel(
      code: 'DXB',
      name: 'Dubai International Airport',
      city: 'Dubai',
    ),
  };

  /// Counts as the design shows them: the log lists only active bookings.
  FlightBookingsOverviewModel overview() => const FlightBookingsOverviewModel(
        totalBookings: 14,
        issuedTickets: 4,
        revenue: 916.81,
        revenueCurrency: 'USD',
        cancellations: 0,
        activeMarkups: 1,
        bookings: _bookings,
      );

  FlightBookingDetailsModel details(String id) {
    final b = _bookings.firstWhere(
      (b) => b.id == id,
      orElse: () =>
          throw const ServerException(message: 'Flight booking not found.'),
    );
    final index = _bookings.indexOf(b);
    final departure = DateTime(2026, 12, 18 + index, 16, 15);
    const duration = 225;
    final airlineCode = b.flightNumber.split('-').first;
    final fees = (b.totalAmount * 0.15 * 100).round() / 100;
    final firstName = b.customerName.split(' ').first;
    return FlightBookingDetailsModel(
      id: b.id,
      pnr: b.pnr,
      ticketId: index == 0
          ? '1b4c8464'
          : (0x1b4c8464 + index * 7919).toRadixString(16),
      status: b.status,
      airlineName: airlineCode == 'SV' ? 'Saudia' : 'Duffel Airways',
      airlineCode: airlineCode,
      cabinClass: 'ECONOMY',
      departureAt: departure,
      // Local airport times: Cairo is two hours behind Abu Dhabi.
      arrivalAt: departure.add(const Duration(minutes: duration - 60)),
      origin: _airports[b.origin] ?? _auh,
      destination: _airports[b.destination] ?? _auh,
      durationMinutes: duration,
      stops: 0,
      aircraft: 'GDS aircraft',
      flightNumber: b.flightNumber,
      cabinBaggage: '7kg',
      checkedBaggage: '23kg',
      flightChangePolicy: 'Non-changeable ticket according to airline rules.',
      orderChangePolicy: 'Make changes to this order up until the initial '
          r'departure date (a change penalty of $90.00 will apply).',
      orderRefundPolicy:
          'Non-refundable ticket according to carrier fare rules.',
      passengers: <FlightPassengerModel>[
        FlightPassengerModel(
          type: PassengerType.adult,
          title: firstName == 'Grace' || firstName == 'Amina' ? 'Ms' : 'Mr',
          fullName: b.customerName,
          dateOfBirth: DateTime(1990, 4, 12),
          nationality: 'TZ',
          passportNumber: 'AB12345$index',
          email: b.customerEmail,
          phone: '+255 700 111 222',
          eTicketNumber: b.eTicketNumber,
        ),
      ],
      baseFare: ((b.totalAmount - fees) * 100).round() / 100,
      taxesAndFees: fees,
      totalPaid: b.totalAmount,
      currency: b.currency,
    );
  }
}
