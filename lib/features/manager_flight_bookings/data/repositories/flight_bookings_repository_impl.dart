import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/data/datasources/flight_bookings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/repositories/flight_bookings_repository.dart';

class FlightBookingsRepositoryImpl implements FlightBookingsRepository {
  const FlightBookingsRepositoryImpl({required this.remoteDataSource});

  final FlightBookingsRemoteDataSource remoteDataSource;

  @override
  Future<Result<FlightBookingsOverviewEntity>> getFlightBookings() =>
      _guard<FlightBookingsOverviewEntity>(remoteDataSource.getFlightBookings);

  @override
  Future<Result<FlightBookingDetailsEntity>> getFlightBooking(String id) =>
      _guard<FlightBookingDetailsEntity>(
        () => remoteDataSource.getFlightBooking(id),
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
