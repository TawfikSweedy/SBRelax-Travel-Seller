import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';

class HotelBookingRequest extends SellerRequest {
  const HotelBookingRequest({
    required super.id,
    required super.reference,
    required super.status,
    required super.customer,
    required super.receivedAt,
    required super.startDate,
    required super.endDate,
    required super.totalUsd,
    required super.listingName,
    required super.listingLocation,
    required this.roomType,
    required this.pricePerNightUsd,
    super.listingImage,
    super.respondedAt,
    this.roomsCount = 1,
    this.adults = 1,
    this.children = 0,
    this.taxesIncluded = true,
    this.specialRequests = '',
    this.contactedAt,
    this.completedAt,
  });

  final String roomType;
  final int roomsCount;
  final int adults;
  final int children;
  final num pricePerNightUsd;
  final bool taxesIncluded;
  final String specialRequests;
  final DateTime? contactedAt;
  final DateTime? completedAt;

  @override
  RequestKind get kind => RequestKind.hotel;

  @override
  HotelBookingRequest withStatus(RequestStatus status, {DateTime? at}) =>
      HotelBookingRequest(
        id: id,
        reference: reference,
        status: status,
        customer: customer,
        receivedAt: receivedAt,
        startDate: startDate,
        endDate: endDate,
        totalUsd: totalUsd,
        listingName: listingName,
        listingLocation: listingLocation,
        listingImage: listingImage,
        respondedAt: status == RequestStatus.confirmed ||
                status == RequestStatus.rejected
            ? at ?? DateTime.now()
            : respondedAt,
        roomType: roomType,
        roomsCount: roomsCount,
        adults: adults,
        children: children,
        pricePerNightUsd: pricePerNightUsd,
        taxesIncluded: taxesIncluded,
        specialRequests: specialRequests,
        contactedAt: contactedAt,
        completedAt: completedAt,
      );

  @override
  List<Object?> get props => <Object?>[
        ...super.props,
        roomType,
        roomsCount,
        adults,
        children,
        pricePerNightUsd,
        taxesIncluded,
        specialRequests,
        contactedAt,
        completedAt,
      ];
}
