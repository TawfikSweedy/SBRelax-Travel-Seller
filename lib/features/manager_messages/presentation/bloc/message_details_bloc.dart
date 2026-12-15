import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/usecases/manager_messages_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_state.dart';

class MessageDetailsBloc
    extends Bloc<MessageDetailsEvent, MessageDetailsState> {
  MessageDetailsBloc({
    required GetManagerMessageUseCase getMessage,
    required MarkMessageReadUseCase markRead,
  })  : _getMessage = getMessage,
        _markRead = markRead,
        super(const MessageDetailsState()) {
    on<LoadMessageDetails>(_onLoad, transformer: droppable());
  }

  final GetManagerMessageUseCase _getMessage;
  final MarkMessageReadUseCase _markRead;

  Future<void> _onLoad(
    LoadMessageDetails event,
    Emitter<MessageDetailsState> emit,
  ) async {
    emit(
      MessageDetailsState(
        status: MessageDetailsStatus.loading,
        message: state.message,
      ),
    );
    final result = await _getMessage(event.messageId);
    final message = result.fold<InboxMessageEntity?>(
      (failure) {
        emit(
          MessageDetailsState(
            status: MessageDetailsStatus.failure,
            errorMessage: failure.message,
          ),
        );
        return null;
      },
      (message) {
        emit(
          MessageDetailsState(
            status: MessageDetailsStatus.loaded,
            message: message,
          ),
        );
        return message;
      },
    );
    if (message == null || message.isRead) return;

    // Opening a message reads it; a failed mark only leaves it unread.
    final marked = await _markRead(message.id);
    marked.fold(
      (_) {},
      (_) => emit(
        MessageDetailsState(
          status: MessageDetailsStatus.loaded,
          message: message.copyWith(isRead: true),
        ),
      ),
    );
  }
}
