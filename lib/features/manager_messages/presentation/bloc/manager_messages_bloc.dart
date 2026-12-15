import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/usecases/manager_messages_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_state.dart';

class ManagerMessagesBloc
    extends Bloc<ManagerMessagesEvent, ManagerMessagesState> {
  ManagerMessagesBloc({
    required GetManagerMessagesUseCase getMessages,
    required MarkMessageReadUseCase markRead,
  })  : _getMessages = getMessages,
        _markRead = markRead,
        super(const ManagerMessagesState()) {
    on<LoadManagerMessages>(_onLoad, transformer: droppable());
    on<RefreshManagerMessages>(_onRefresh, transformer: droppable());
    on<ManagerMessagesFilterChanged>(_onFilterChanged);
    on<MarkMessageReadRequested>(_onMarkRead);
  }

  final GetManagerMessagesUseCase _getMessages;
  final MarkMessageReadUseCase _markRead;

  Future<void> _onLoad(
    LoadManagerMessages event,
    Emitter<ManagerMessagesState> emit,
  ) async {
    emit(state.copyWith(status: MessagesLoadStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    RefreshManagerMessages event,
    Emitter<ManagerMessagesState> emit,
  ) =>
      _fetch(emit);

  Future<void> _fetch(Emitter<ManagerMessagesState> emit) async {
    final result = await _getMessages();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: MessagesLoadStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (messages) => emit(
        state.copyWith(
          status: MessagesLoadStatus.loaded,
          messages: messages,
          errorMessage: () => null,
        ),
      ),
    );
  }

  void _onFilterChanged(
    ManagerMessagesFilterChanged event,
    Emitter<ManagerMessagesState> emit,
  ) {
    emit(state.copyWith(filter: event.filter));
  }

  Future<void> _onMarkRead(
    MarkMessageReadRequested event,
    Emitter<ManagerMessagesState> emit,
  ) async {
    final id = event.messageId;
    if (state.markingIds.contains(id)) return;
    emit(
      state.copyWith(
        markingIds: <String>{...state.markingIds, id},
        markReadError: () => null,
      ),
    );
    final result = await _markRead(id);
    final markingIds = <String>{...state.markingIds}..remove(id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          markingIds: markingIds,
          markReadError: () => failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          markingIds: markingIds,
          messages: (state.messages ?? const <InboxMessageEntity>[])
              .map((m) => m.id == id ? m.copyWith(isRead: true) : m)
              .toList(),
        ),
      ),
    );
  }
}
