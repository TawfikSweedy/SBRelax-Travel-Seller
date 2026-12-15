import 'package:equatable/equatable.dart';

/// A message sent to the team through the contact form.
class InboxMessageEntity extends Equatable {
  const InboxMessageEntity({
    required this.id,
    required this.senderName,
    required this.senderEmail,
    required this.subject,
    required this.body,
    required this.preview,
    required this.isRead,
    this.senderPhone,
    this.sentAt,
  });

  final String id;
  final String senderName;
  final String senderEmail;
  final String? senderPhone;
  final String subject;

  /// The full message, line breaks kept.
  final String body;

  /// A short one-paragraph summary for the list.
  final String preview;
  final DateTime? sentAt;
  final bool isRead;

  InboxMessageEntity copyWith({bool? isRead}) => InboxMessageEntity(
        id: id,
        senderName: senderName,
        senderEmail: senderEmail,
        senderPhone: senderPhone,
        subject: subject,
        body: body,
        preview: preview,
        sentAt: sentAt,
        isRead: isRead ?? this.isRead,
      );

  @override
  List<Object?> get props => <Object?>[
        id,
        senderName,
        senderEmail,
        senderPhone,
        subject,
        body,
        preview,
        sentAt,
        isRead,
      ];
}
