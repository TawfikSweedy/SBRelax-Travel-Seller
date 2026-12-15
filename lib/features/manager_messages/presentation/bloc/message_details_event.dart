import 'package:equatable/equatable.dart';

sealed class MessageDetailsEvent extends Equatable {
  const MessageDetailsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// Loads the message and marks it read when it wasn't.
final class LoadMessageDetails extends MessageDetailsEvent {
  const LoadMessageDetails(this.messageId);

  final String messageId;

  @override
  List<Object?> get props => <Object?>[messageId];
}
