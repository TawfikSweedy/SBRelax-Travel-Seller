import 'package:flutter_test/flutter_test.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/data/models/inbox_message_model.dart';

void main() {
  test('parses a message and builds the preview from the body', () {
    final m = InboxMessageModel.fromJson(const <String, dynamic>{
      'id': 7,
      'sender_name': 'Mohamed Ali',
      'sender_email': 'm.ali@mail.com',
      'sender_phone': '  ',
      'subject': 'Visa status question',
      'body': 'Hello,\nI applied last week.\n\nThanks',
      'sent_at': '2026-12-09T09:02:11Z',
      'is_read': false,
    });
    expect(m.id, '7');
    expect(m.senderPhone, isNull);
    expect(m.preview, 'Hello, I applied last week. Thanks');
    expect(m.sentAt, DateTime.utc(2026, 12, 9, 9, 2, 11).toLocal());
    expect(m.isRead, isFalse);
  });

  test('read state comes from is_read, read_at or status', () {
    bool read(Map<String, dynamic> json) =>
        InboxMessageModel.fromJson(json).isRead;
    expect(read(const <String, dynamic>{'is_read': 1}), isTrue);
    expect(read(const <String, dynamic>{'read_at': '2026-12-09'}), isTrue);
    expect(read(const <String, dynamic>{'status': 'READ'}), isTrue);
    expect(read(const <String, dynamic>{'status': 'unread'}), isFalse);
  });

  test('accepts a bare list or a messages wrapper', () {
    const item = <String, dynamic>{'id': 'a', 'subject': 'Hi'};
    expect(inboxMessagesFromJson(const <dynamic>[item]).single.id, 'a');
    expect(
      inboxMessagesFromJson(const <String, dynamic>{
        'messages': <dynamic>[item],
      }).single.subject,
      'Hi',
    );
    expect(inboxMessagesFromJson(null), isEmpty);
  });
}
