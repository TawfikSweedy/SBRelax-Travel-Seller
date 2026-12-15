import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';

abstract class ManagerMessagesRepository {
  Future<Result<List<InboxMessageEntity>>> getMessages();

  Future<Result<InboxMessageEntity>> getMessage(String id);

  Future<Result<void>> markMessageRead(String id);
}
