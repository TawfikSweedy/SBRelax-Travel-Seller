import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';

abstract class HotelListingsRepository {
  Future<Result<AgentAccountsOverviewEntity>> getAgentAccounts();

  Future<Result<AgentAccountEntity>> getAgentAccount(String id);

  Future<Result<void>> applyAgentDecision({
    required String id,
    required AgentDecision decision,
    required String notes,
  });

  Future<Result<HotelListingsOverviewEntity>> getHotelListings();

  Future<Result<HotelListingDetailsEntity>> getHotelListing(String id);

  Future<Result<void>> applyHotelDecision({
    required String id,
    required HotelDecision decision,
    required String notes,
  });
}
