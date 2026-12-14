import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';

class HomeOverviewModel extends HomeOverviewEntity {
  const HomeOverviewModel({
    required super.firstName,
    required super.fullName,
    required super.email,
    required super.phone,
    required super.companyName,
    required super.memberSince,
    required super.isActive,
    required super.isVerifiedPartner,
    required super.carRentalSummary,
    required super.stats,
    required super.portfolioReadiness,
    required super.recentListings,
  });

  factory HomeOverviewModel.fromJson(Map<String, dynamic> json) {
    final carJson = json['carRentalSummary'];
    final statsJson = json['stats'];
    final readinessJson = json['portfolioReadiness'];
    final listingsJson = json['recentListings'] as List? ?? const <dynamic>[];

    return HomeOverviewModel(
      firstName: json['firstName']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      companyName: json['companyName']?.toString() ?? '',
      memberSince: json['memberSince']?.toString() ?? '',
      isActive: json['isActive'] as bool? ?? true,
      isVerifiedPartner: json['isVerifiedPartner'] as bool? ?? true,
      carRentalSummary: CarRentalSummaryModel.fromJson(
        carJson is Map<String, dynamic> ? carJson : const <String, dynamic>{},
      ),
      stats: HomeStatsModel.fromJson(
        statsJson is Map<String, dynamic>
            ? statsJson
            : const <String, dynamic>{},
      ),
      portfolioReadiness: PortfolioReadinessModel.fromJson(
        readinessJson is Map<String, dynamic>
            ? readinessJson
            : const <String, dynamic>{},
      ),
      recentListings: listingsJson
          .whereType<Map<String, dynamic>>()
          .map(RecentHotelListingModel.fromJson)
          .toList(),
    );
  }
}

class CarRentalSummaryModel extends CarRentalSummaryEntity {
  const CarRentalSummaryModel({
    required super.totalVehicles,
    required super.approvedVehicles,
    required super.rentalRequests,
    required super.needReview,
    required super.confirmedCompleted,
    required super.confirmedRequestValueUsd,
  });

  factory CarRentalSummaryModel.fromJson(Map<String, dynamic> json) {
    return CarRentalSummaryModel(
      totalVehicles: (json['totalVehicles'] as num?)?.toInt() ?? 0,
      approvedVehicles: (json['approvedVehicles'] as num?)?.toInt() ?? 0,
      rentalRequests: (json['rentalRequests'] as num?)?.toInt() ?? 0,
      needReview: (json['needReview'] as num?)?.toInt() ?? 0,
      confirmedCompleted: (json['confirmedCompleted'] as num?)?.toInt() ?? 0,
      confirmedRequestValueUsd: (json['confirmedRequestValueUsd'] as num?) ?? 0,
    );
  }
}

class HomeStatsModel extends HomeStatsEntity {
  const HomeStatsModel({
    required super.totalVehicles,
    required super.approvedVehicles,
    required super.totalHotels,
    required super.approvedStays,
    required super.underReview,
    required super.customerViews,
    required super.guestReviews,
    required super.archived,
  });

  factory HomeStatsModel.fromJson(Map<String, dynamic> json) {
    return HomeStatsModel(
      totalVehicles: (json['totalVehicles'] as num?)?.toInt() ?? 0,
      approvedVehicles: (json['approvedVehicles'] as num?)?.toInt() ?? 0,
      totalHotels: (json['totalHotels'] as num?)?.toInt() ?? 0,
      approvedStays: (json['approvedStays'] as num?)?.toInt() ?? 0,
      underReview: (json['underReview'] as num?)?.toInt() ?? 0,
      customerViews: (json['customerViews'] as num?)?.toInt() ?? 0,
      guestReviews: (json['guestReviews'] as num?)?.toInt() ?? 0,
      archived: (json['archived'] as num?)?.toInt() ?? 0,
    );
  }
}

class PortfolioReadinessModel extends PortfolioReadinessEntity {
  const PortfolioReadinessModel({
    required super.percentage,
    required super.liveStays,
    required super.pending,
    required super.total,
  });

  factory PortfolioReadinessModel.fromJson(Map<String, dynamic> json) {
    return PortfolioReadinessModel(
      percentage: (json['percentage'] as num?)?.toInt() ?? 0,
      liveStays: (json['liveStays'] as num?)?.toInt() ?? 0,
      pending: (json['pending'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );
  }
}

class RecentHotelListingModel extends RecentHotelListingEntity {
  const RecentHotelListingModel({
    required super.id,
    required super.name,
    required super.location,
    required super.referenceCode,
    required super.status,
    required super.imagePath,
    required super.viewsCount,
    required super.messagesCount,
    required super.rating,
    required super.priceUsd,
    super.isLocalAsset,
    super.adminNote,
  });

  factory RecentHotelListingModel.fromJson(Map<String, dynamic> json) {
    final rawImage = json['imageUrl']?.toString() ?? '';
    final imagePath = rawImage.startsWith('http') || rawImage.isEmpty
        ? rawImage
        : '${ApiEndpoints.imageBaseUrl}$rawImage';

    return RecentHotelListingModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      referenceCode: json['referenceCode']?.toString() ?? '',
      status: _parseStatus(json['status']?.toString()),
      imagePath: imagePath,
      viewsCount: (json['viewsCount'] as num?)?.toInt() ?? 0,
      messagesCount: (json['messagesCount'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      priceUsd: (json['priceUsd'] as num?) ?? 0,
      adminNote: json['adminNote']?.toString(),
    );
  }

  static ListingStatus _parseStatus(String? value) {
    switch (value?.toLowerCase()) {
      case 'approved':
        return ListingStatus.approved;
      case 'rejected':
        return ListingStatus.rejected;
      default:
        return ListingStatus.underReview;
    }
  }
}
