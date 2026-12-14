import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/data/datasources/hotels_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/repositories/hotels_repository.dart';

class HotelsRepositoryImpl implements HotelsRepository {
  const HotelsRepositoryImpl({required this.remoteDataSource});

  final HotelsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<HotelEntity>>> getHotels() async {
    try {
      final data = await remoteDataSource.getHotels();
      return Success<List<HotelEntity>>(data);
    } on ServerException catch (e) {
      return Error<List<HotelEntity>>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<List<HotelEntity>>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<List<HotelEntity>>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> restoreHotel(String id) async {
    try {
      await remoteDataSource.restoreHotel(id);
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> deleteHotel(String id) async {
    try {
      await remoteDataSource.deleteHotel(id);
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> saveRoomInventory(List<HotelEntity> hotels) async {
    try {
      await remoteDataSource.saveRoomInventory(hotels);
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> createHotel(HotelDraft draft) =>
      _guard(() => remoteDataSource.createHotel(draft));

  @override
  Future<Result<void>> updateHotel(HotelDraft draft) =>
      _guard(() => remoteDataSource.updateHotel(draft));

  Future<Result<void>> _guard(Future<void> Function() request) async {
    try {
      await request();
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }
}
