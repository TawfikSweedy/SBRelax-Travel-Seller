import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';

enum MessageDetailsStatus { initial, loading, loaded, failure }

class MessageDetailsState extends Equatable {
  const MessageDetailsState({
    this.status = MessageDetailsStatus.initial,
    this.message,
    this.errorMessage,
  });

  final MessageDetailsStatus status;
  final InboxMessageEntity? message;
  final String? errorMessage;

  @override
  List<Object?> get props => <Object?>[status, message, errorMessage];
}
