import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';

enum MessagesLoadStatus { initial, loading, loaded, failure }

enum MessagesFilter { all, unread, read }

class ManagerMessagesState extends Equatable {
  const ManagerMessagesState({
    this.status = MessagesLoadStatus.initial,
    this.messages,
    this.filter = MessagesFilter.all,
    this.markingIds = const <String>{},
    this.errorMessage,
    this.markReadError,
  });

  final MessagesLoadStatus status;
  final List<InboxMessageEntity>? messages;
  final MessagesFilter filter;

  /// Messages whose "Mark Read" call is in flight.
  final Set<String> markingIds;
  final String? errorMessage;

  /// Set once when a "Mark Read" call fails, for a SnackBar.
  final String? markReadError;

  /// Messages matching the chip.
  List<InboxMessageEntity> get visibleMessages => <InboxMessageEntity>[
        for (final message in messages ?? const <InboxMessageEntity>[])
          if (switch (filter) {
            MessagesFilter.all => true,
            MessagesFilter.unread => !message.isRead,
            MessagesFilter.read => message.isRead,
          })
            message,
      ];

  ManagerMessagesState copyWith({
    MessagesLoadStatus? status,
    List<InboxMessageEntity>? messages,
    MessagesFilter? filter,
    Set<String>? markingIds,
    String? Function()? errorMessage,
    String? Function()? markReadError,
  }) =>
      ManagerMessagesState(
        status: status ?? this.status,
        messages: messages ?? this.messages,
        filter: filter ?? this.filter,
        markingIds: markingIds ?? this.markingIds,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
        markReadError:
            markReadError != null ? markReadError() : this.markReadError,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        messages,
        filter,
        markingIds,
        errorMessage,
        markReadError,
      ];
}
