import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/repositories/hotel_listings_repository.dart';

class GetAgentAccountsUseCase {
  const GetAgentAccountsUseCase(this.repository);

  final HotelListingsRepository repository;

  Future<Result<AgentAccountsOverviewEntity>> call() =>
      repository.getAgentAccounts();
}

class GetAgentAccountUseCase {
  const GetAgentAccountUseCase(this.repository);

  final HotelListingsRepository repository;

  Future<Result<AgentAccountEntity>> call(String id) =>
      repository.getAgentAccount(id);
}

class ApplyAgentDecisionUseCase {
  const ApplyAgentDecisionUseCase(this.repository);

  final HotelListingsRepository repository;

  Future<Result<void>> call({
    required String id,
    required AgentDecision decision,
    required String notes,
  }) =>
      repository.applyAgentDecision(id: id, decision: decision, notes: notes);
}

class GetHotelListingsUseCase {
  const GetHotelListingsUseCase(this.repository);

  final HotelListingsRepository repository;

  Future<Result<HotelListingsOverviewEntity>> call() =>
      repository.getHotelListings();
}

class GetHotelListingUseCase {
  const GetHotelListingUseCase(this.repository);

  final HotelListingsRepository repository;

  Future<Result<HotelListingDetailsEntity>> call(String id) =>
      repository.getHotelListing(id);
}

class ApplyHotelDecisionUseCase {
  const ApplyHotelDecisionUseCase(this.repository);

  final HotelListingsRepository repository;

  Future<Result<void>> call({
    required String id,
    required HotelDecision decision,
    required String notes,
  }) =>
      repository.applyHotelDecision(id: id, decision: decision, notes: notes);
}
