import 'package:equatable/equatable.dart';

class HomeOverviewEntity extends Equatable {
  const HomeOverviewEntity({
    required this.firstName,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.companyName,
    required this.memberSince,
    required this.isActive,
    required this.isVerifiedPartner,
    required this.carRentalSummary,
    required this.stats,
    required this.portfolioReadiness,
    required this.recentListings,
  });

  final String firstName;
  final String fullName;
  final String email;
  final String phone;
  final String companyName;
  final String memberSince;
  final bool isActive;
  final bool isVerifiedPartner;
  final CarRentalSummaryEntity carRentalSummary;
  final HomeStatsEntity stats;
  final PortfolioReadinessEntity portfolioReadiness;
  final List<RecentHotelListingEntity> recentListings;

  @override
  List<Object?> get props => <Object?>[
        firstName,
        fullName,
        email,
        phone,
        companyName,
        memberSince,
        isActive,
        isVerifiedPartner,
        carRentalSummary,
        stats,
        portfolioReadiness,
        recentListings,
      ];
}

class CarRentalSummaryEntity extends Equatable {
  const CarRentalSummaryEntity({
    required this.totalVehicles,
    required this.approvedVehicles,
    required this.rentalRequests,
    required this.needReview,
    required this.confirmedCompleted,
    required this.confirmedRequestValueUsd,
  });

  final int totalVehicles;
  final int approvedVehicles;
  final int rentalRequests;
  final int needReview;
  final int confirmedCompleted;
  final num confirmedRequestValueUsd;

  @override
  List<Object?> get props => <Object?>[
        totalVehicles,
        approvedVehicles,
        rentalRequests,
        needReview,
        confirmedCompleted,
        confirmedRequestValueUsd,
      ];
}

class HomeStatsEntity extends Equatable {
  const HomeStatsEntity({
    required this.totalVehicles,
    required this.approvedVehicles,
    required this.totalHotels,
    required this.approvedStays,
    required this.underReview,
    required this.customerViews,
    required this.guestReviews,
    required this.archived,
  });

  final int totalVehicles;
  final int approvedVehicles;
  final int totalHotels;
  final int approvedStays;
  final int underReview;
  final int customerViews;
  final int guestReviews;
  final int archived;

  @override
  List<Object?> get props => <Object?>[
        totalVehicles,
        approvedVehicles,
        totalHotels,
        approvedStays,
        underReview,
        customerViews,
        guestReviews,
        archived,
      ];
}

class PortfolioReadinessEntity extends Equatable {
  const PortfolioReadinessEntity({
    required this.percentage,
    required this.liveStays,
    required this.pending,
    required this.total,
  });

  final int percentage;
  final int liveStays;
  final int pending;
  final int total;

  @override
  List<Object?> get props => <Object?>[percentage, liveStays, pending, total];
}

enum ListingStatus { approved, underReview, rejected }

class RecentHotelListingEntity extends Equatable {
  const RecentHotelListingEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.referenceCode,
    required this.status,
    required this.imagePath,
    required this.viewsCount,
    required this.messagesCount,
    required this.rating,
    required this.priceUsd,
    this.isLocalAsset = false,
    this.adminNote,
  });

  final String id;
  final String name;
  final String location;
  final String referenceCode;
  final ListingStatus status;
  final String imagePath;
  final bool isLocalAsset;
  final int viewsCount;
  final int messagesCount;
  final double rating;
  final num priceUsd;
  final String? adminNote;

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        location,
        referenceCode,
        status,
        imagePath,
        isLocalAsset,
        viewsCount,
        messagesCount,
        rating,
        priceUsd,
        adminNote,
      ];
}
