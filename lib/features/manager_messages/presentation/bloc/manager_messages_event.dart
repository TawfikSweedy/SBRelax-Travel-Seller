import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_state.dart';

sealed class ManagerMessagesEvent extends Equatable {
  const ManagerMessagesEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadManagerMessages extends ManagerMessagesEvent {
  const LoadManagerMessages();
}

/// Reloads without hiding the current list, e.g. on pull-to-refresh.
final class RefreshManagerMessages extends ManagerMessagesEvent {
  const RefreshManagerMessages();
}

final class ManagerMessagesFilterChanged extends ManagerMessagesEvent {
  const ManagerMessagesFilterChanged(this.filter);

  final MessagesFilter filter;

  @override
  List<Object?> get props => <Object?>[filter];
}

final class MarkMessageReadRequested extends ManagerMessagesEvent {
  const MarkMessageReadRequested(this.messageId);

  final String messageId;

  @override
  List<Object?> get props => <Object?>[messageId];
}
