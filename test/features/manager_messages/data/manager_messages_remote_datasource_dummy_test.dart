import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/data/datasources/manager_messages_remote_datasource.dart';

class _MockDio extends Mock implements DioClient {}

class _MockStorage extends Mock implements ISecureStorageService {}

void main() {
  late ManagerMessagesRemoteDataSourceImpl dataSource;

  setUp(() {
    final storage = _MockStorage();
    when(() => storage.readSecureData(AppConstants.accessTokenKey))
        .thenAnswer((_) async => 'dummy_access_token');
    dataSource = ManagerMessagesRemoteDataSourceImpl(
      dioClient: _MockDio(),
      secureStorageService: storage,
    );
  });

  test('the inbox matches the design', () async {
    final messages = await dataSource.getMessages();
    expect(messages, hasLength(9));
    expect(
      messages.take(3).map((m) => (m.senderName, m.isRead)),
      <(String, bool)>[
        ('Mohamed Ali', false),
        ('Laura Smith', false),
        ('Peter K.', true),
      ],
    );
    final first = await dataSource.getMessage('msg-1');
    expect(first.sentAt, DateTime(2026, 12, 9, 9, 2, 11));
    expect(first.body, contains('(EV-30411)'));
  });

  test('marking read sticks, and unknown ids throw', () async {
    await dataSource.markMessageRead('msg-2');
    expect((await dataSource.getMessage('msg-2')).isRead, isTrue);
    expect(
      (await dataSource.getMessages())
          .firstWhere((m) => m.id == 'msg-2')
          .isRead,
      isTrue,
    );
    expect(
      () => dataSource.markMessageRead('nope'),
      throwsA(isA<ServerException>()),
    );
  });
}
