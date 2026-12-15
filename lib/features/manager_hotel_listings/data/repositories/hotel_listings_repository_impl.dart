import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/data/datasources/hotel_listings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/repositories/hotel_listings_repository.dart';

class HotelListingsRepositoryImpl implements HotelListingsRepository {
  const HotelListingsRepositoryImpl({required this.remoteDataSource});

  final HotelListingsRemoteDataSource remoteDataSource;

  @override
  Future<Result<AgentAccountsOverviewEntity>> getAgentAccounts() =>
      _guard<AgentAccountsOverviewEntity>(remoteDataSource.getAgentAccounts);

  @override
  Future<Result<AgentAccountEntity>> getAgentAccount(String id) =>
      _guard<AgentAccountEntity>(() => remoteDataSource.getAgentAccount(id));

  @override
  Future<Result<void>> applyAgentDecision({
    required String id,
    required AgentDecision decision,
    required String notes,
  }) =>
      _guard<void>(
        () => remoteDataSource.applyAgentDecision(
          id: id,
          decision: decision,
          notes: notes,
        ),
      );

  @override
  Future<Result<HotelListingsOverviewEntity>> getHotelListings() =>
      _guard<HotelListingsOverviewEntity>(remoteDataSource.getHotelListings);

  @override
  Future<Result<HotelListingDetailsEntity>> getHotelListing(String id) =>
      _guard<HotelListingDetailsEntity>(
        () => remoteDataSource.getHotelListing(id),
      );

  @override
  Future<Result<void>> applyHotelDecision({
    required String id,
    required HotelDecision decision,
    required String notes,
  }) =>
      _guard<void>(
        () => remoteDataSource.applyHotelDecision(
          id: id,
          decision: decision,
          notes: notes,
        ),
      );

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Success<T>(await call());
    } on ServerException catch (e) {
      return Error<T>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<T>(NetworkFailure(message: e.message));
    } catch (_) {
      return Error<T>(const UnexpectedFailure());
    }
  }
}
