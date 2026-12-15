import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/usecases/manager_messages_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_state.dart';

class _MockGetMessage extends Mock implements GetManagerMessageUseCase {}

class _MockMarkRead extends Mock implements MarkMessageReadUseCase {}

const InboxMessageEntity _unread = InboxMessageEntity(
  id: 'a',
  senderName: 'Mohamed Ali',
  senderEmail: 'm.ali@mail.com',
  subject: 'Visa status question',
  body: 'Hello',
  preview: 'Hello',
  isRead: false,
);

void main() {
  late _MockGetMessage getMessage;
  late _MockMarkRead markRead;

  setUp(() {
    getMessage = _MockGetMessage();
    markRead = _MockMarkRead();
  });

  MessageDetailsBloc build() =>
      MessageDetailsBloc(getMessage: getMessage, markRead: markRead);

  blocTest<MessageDetailsBloc, MessageDetailsState>(
    'opening an unread message marks it read',
    setUp: () {
      when(() => getMessage('a'))
          .thenAnswer((_) async => const Success<InboxMessageEntity>(_unread));
      when(() => markRead('a'))
          .thenAnswer((_) async => const Success<void>(null));
    },
    build: build,
    act: (bloc) => bloc.add(const LoadMessageDetails('a')),
    expect: () => <MessageDetailsState>[
      const MessageDetailsState(status: MessageDetailsStatus.loading),
      const MessageDetailsState(
        status: MessageDetailsStatus.loaded,
        message: _unread,
      ),
      MessageDetailsState(
        status: MessageDetailsStatus.loaded,
        message: _unread.copyWith(isRead: true),
      ),
    ],
  );

  blocTest<MessageDetailsBloc, MessageDetailsState>(
    'a read message is not marked again',
    setUp: () => when(() => getMessage('a')).thenAnswer(
      (_) async => Success<InboxMessageEntity>(_unread.copyWith(isRead: true)),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadMessageDetails('a')),
    skip: 1,
    expect: () => <MessageDetailsState>[
      MessageDetailsState(
        status: MessageDetailsStatus.loaded,
        message: _unread.copyWith(isRead: true),
      ),
    ],
    verify: (_) => verifyNever(() => markRead(any())),
  );

  blocTest<MessageDetailsBloc, MessageDetailsState>(
    'a failed load shows the error',
    setUp: () => when(() => getMessage('a')).thenAnswer(
      (_) async =>
          const Error<InboxMessageEntity>(ServerFailure(message: 'Gone')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadMessageDetails('a')),
    skip: 1,
    expect: () => <MessageDetailsState>[
      const MessageDetailsState(
        status: MessageDetailsStatus.failure,
        errorMessage: 'Gone',
      ),
    ],
  );
}
