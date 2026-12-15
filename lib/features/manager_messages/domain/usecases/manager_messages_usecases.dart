import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/repositories/manager_messages_repository.dart';

class GetManagerMessagesUseCase {
  const GetManagerMessagesUseCase(this.repository);

  final ManagerMessagesRepository repository;

  Future<Result<List<InboxMessageEntity>>> call() => repository.getMessages();
}

class GetManagerMessageUseCase {
  const GetManagerMessageUseCase(this.repository);

  final ManagerMessagesRepository repository;

  Future<Result<InboxMessageEntity>> call(String id) =>
      repository.getMessage(id);
}

class MarkMessageReadUseCase {
  const MarkMessageReadUseCase(this.repository);

  final ManagerMessagesRepository repository;

  Future<Result<void>> call(String id) => repository.markMessageRead(id);
}
