import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/usecases/manager_messages_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_state.dart';

class _MockGetMessages extends Mock implements GetManagerMessagesUseCase {}

class _MockMarkRead extends Mock implements MarkMessageReadUseCase {}

InboxMessageEntity _message(String id, {required bool isRead}) =>
    InboxMessageEntity(
      id: id,
      senderName: 'Sender $id',
      senderEmail: '$id@mail.com',
      subject: 'Subject',
      body: 'Body',
      preview: 'Body',
      isRead: isRead,
    );

void main() {
  late _MockGetMessages getMessages;
  late _MockMarkRead markRead;

  final unread = _message('a', isRead: false);
  final read = _message('b', isRead: true);
  final loaded = ManagerMessagesState(
    status: MessagesLoadStatus.loaded,
    messages: <InboxMessageEntity>[unread, read],
  );

  setUp(() {
    getMessages = _MockGetMessages();
    markRead = _MockMarkRead();
  });

  ManagerMessagesBloc build() =>
      ManagerMessagesBloc(getMessages: getMessages, markRead: markRead);

  blocTest<ManagerMessagesBloc, ManagerMessagesState>(
    'loads the inbox',
    setUp: () => when(() => getMessages()).thenAnswer(
      (_) async => Success<List<InboxMessageEntity>>(
        <InboxMessageEntity>[unread, read],
      ),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerMessages()),
    expect: () => <ManagerMessagesState>[
      const ManagerMessagesState(status: MessagesLoadStatus.loading),
      loaded,
    ],
  );

  blocTest<ManagerMessagesBloc, ManagerMessagesState>(
    'a failed load shows the error',
    setUp: () => when(() => getMessages()).thenAnswer(
      (_) async => const Error<List<InboxMessageEntity>>(
        ServerFailure(message: 'Down'),
      ),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadManagerMessages()),
    expect: () => <ManagerMessagesState>[
      const ManagerMessagesState(status: MessagesLoadStatus.loading),
      const ManagerMessagesState(
        status: MessagesLoadStatus.failure,
        errorMessage: 'Down',
      ),
    ],
  );

  test('the chips filter by read state', () {
    expect(
      loaded.copyWith(filter: MessagesFilter.unread).visibleMessages,
      <InboxMessageEntity>[unread],
    );
    expect(
      loaded.copyWith(filter: MessagesFilter.read).visibleMessages,
      <InboxMessageEntity>[read],
    );
    expect(loaded.visibleMessages, hasLength(2));
  });

  blocTest<ManagerMessagesBloc, ManagerMessagesState>(
    'Mark Read updates the card once the call succeeds',
    setUp: () => when(() => markRead('a'))
        .thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const MarkMessageReadRequested('a')),
    expect: () => <ManagerMessagesState>[
      loaded.copyWith(markingIds: <String>{'a'}),
      loaded.copyWith(
        messages: <InboxMessageEntity>[unread.copyWith(isRead: true), read],
      ),
    ],
  );

  blocTest<ManagerMessagesBloc, ManagerMessagesState>(
    'a failed Mark Read keeps the message unread and reports why',
    setUp: () => when(() => markRead('a')).thenAnswer(
      (_) async => const Error<void>(NetworkFailure(message: 'Offline')),
    ),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const MarkMessageReadRequested('a')),
    expect: () => <ManagerMessagesState>[
      loaded.copyWith(markingIds: <String>{'a'}),
      loaded.copyWith(markReadError: () => 'Offline'),
    ],
  );
}
