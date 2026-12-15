import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/data/datasources/manager_messages_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/repositories/manager_messages_repository.dart';

class ManagerMessagesRepositoryImpl implements ManagerMessagesRepository {
  const ManagerMessagesRepositoryImpl({required this.remoteDataSource});

  final ManagerMessagesRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<InboxMessageEntity>>> getMessages() =>
      _guard<List<InboxMessageEntity>>(remoteDataSource.getMessages);

  @override
  Future<Result<InboxMessageEntity>> getMessage(String id) =>
      _guard<InboxMessageEntity>(() => remoteDataSource.getMessage(id));

  @override
  Future<Result<void>> markMessageRead(String id) =>
      _guard<void>(() => remoteDataSource.markMessageRead(id));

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
