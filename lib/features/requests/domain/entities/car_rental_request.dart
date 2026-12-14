import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';

/// How the customer gets the car.
enum CarHandover { airport, branch, delivery }

/// A paper the renter uploaded (licence, ID...).
class CustomerDocument extends Equatable {
  const CustomerDocument({
    required this.name,
    required this.url,
    this.sizeBytes = 0,
    this.isVerified = false,
  });

  final String name;
  final String url;
  final int sizeBytes;
  final bool isVerified;

  /// "PDF", "JPG"...
  String get format {
    final path = Uri.tryParse(url)?.path ?? url;
    final dot = path.lastIndexOf('.');
    return dot < 0 ? '' : path.substring(dot + 1).toUpperCase();
  }

  bool get isImage =>
      const <String>{'JPG', 'JPEG', 'PNG', 'WEBP', 'HEIC'}.contains(format);

  @override
  List<Object?> get props => <Object?>[name, url, sizeBytes, isVerified];
}

class CarRentalRequest extends SellerRequest {
  const CarRentalRequest({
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
    required this.category,
    required this.specsSummary,
    required this.handover,
    required this.pickupLocation,
    required this.pricePerDayUsd,
    super.listingImage,
    super.respondedAt,
    this.withDriver = false,
    this.depositUsd,
    this.documents = const <CustomerDocument>[],
  });

  /// "SUV", "Sedan".
  final String category;

  /// "Automatic · 7 Seats · Petrol".
  final String specsSummary;
  final CarHandover handover;
  final String pickupLocation;
  final bool withDriver;
  final num pricePerDayUsd;

  /// Refundable; null when none is asked.
  final num? depositUsd;
  final List<CustomerDocument> documents;

  @override
  RequestKind get kind => RequestKind.car;

  @override
  CarRentalRequest withStatus(RequestStatus status, {DateTime? at}) =>
      CarRentalRequest(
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
        category: category,
        specsSummary: specsSummary,
        handover: handover,
        pickupLocation: pickupLocation,
        withDriver: withDriver,
        pricePerDayUsd: pricePerDayUsd,
        depositUsd: depositUsd,
        documents: documents,
      );

  @override
  List<Object?> get props => <Object?>[
        ...super.props,
        category,
        specsSummary,
        handover,
        pickupLocation,
        withDriver,
        pricePerDayUsd,
        depositUsd,
        documents,
      ];
}
