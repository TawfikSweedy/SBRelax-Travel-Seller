import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';

String _string(dynamic value) => value == null ? '' : '$value'.trim();

String? _stringOrNull(dynamic value) {
  final text = _string(value);
  return text.isEmpty ? null : text;
}

/// [body] on one line, for a list preview.
String messagePreviewFrom(String body) =>
    body.replaceAll(RegExp(r'\s+'), ' ').trim();

bool _isRead(Map<String, dynamic> json) {
  final read = json['is_read'];
  if (read is bool) return read;
  if (read is num) return read != 0;
  if (json['read_at'] != null) return true;
  return _string(json['status']).toLowerCase() == 'read';
}

class InboxMessageModel extends InboxMessageEntity {
  const InboxMessageModel({
    required super.id,
    required super.senderName,
    required super.senderEmail,
    required super.subject,
    required super.body,
    required super.preview,
    required super.isRead,
    super.senderPhone,
    super.sentAt,
  });

  factory InboxMessageModel.fromJson(Map<String, dynamic> json) {
    final body = _string(json['body'] ?? json['message']);
    final sentAt = json['sent_at'] ?? json['created_at'];
    return InboxMessageModel(
      id: _string(json['id']),
      senderName: _string(json['sender_name'] ?? json['name']),
      senderEmail: _string(json['sender_email'] ?? json['email']),
      senderPhone: _stringOrNull(json['sender_phone'] ?? json['phone']),
      subject: _string(json['subject']),
      body: body,
      preview: _stringOrNull(json['preview']) ?? messagePreviewFrom(body),
      sentAt: sentAt is String ? DateTime.tryParse(sentAt)?.toLocal() : null,
      isRead: _isRead(json),
    );
  }
}

/// Accepts a bare list or `{messages: [...]}`.
List<InboxMessageModel> inboxMessagesFromJson(dynamic data) {
  final list = data is Map<String, dynamic> ? data['messages'] : data;
  return list is List
      ? list
          .whereType<Map<String, dynamic>>()
          .map(InboxMessageModel.fromJson)
          .toList()
      : const <InboxMessageModel>[];
}
