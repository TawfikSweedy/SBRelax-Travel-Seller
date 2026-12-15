import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/data/models/inbox_message_model.dart';

abstract class ManagerMessagesRemoteDataSource {
  Future<List<InboxMessageModel>> getMessages();

  Future<InboxMessageModel> getMessage(String id);

  Future<void> markMessageRead(String id);
}

class ManagerMessagesRemoteDataSourceImpl
    implements ManagerMessagesRemoteDataSource {
  ManagerMessagesRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove the dummy data when the messages APIs are ready.
  static final _DummyMessages _dummy = _DummyMessages();

  Future<bool> _isDummy() async =>
      await secureStorageService.readSecureData(AppConstants.accessTokenKey) ==
      'dummy_access_token';

  dynamic _data(dynamic body) =>
      body is Map<String, dynamic> ? body['data'] : null;

  @override
  Future<List<InboxMessageModel>> getMessages() async {
    if (await _isDummy()) return _dummy.messages();
    final response = await dioClient.get(ApiEndpoints.managerMessages);
    return inboxMessagesFromJson(_data(response.data));
  }

  @override
  Future<InboxMessageModel> getMessage(String id) async {
    if (await _isDummy()) return _dummy.message(id);
    final response = await dioClient.get(ApiEndpoints.managerMessage(id));
    final data = _data(response.data);
    return InboxMessageModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  @override
  Future<void> markMessageRead(String id) async {
    if (await _isDummy()) return _dummy.markRead(id);
    await dioClient.patch(ApiEndpoints.managerMessageRead(id));
  }
}

/// In-memory inbox: read marks last until the app restarts.
class _DummyMessages {
  _DummyMessages();

  static final List<InboxMessageModel> _seed = <InboxMessageModel>[
    InboxMessageModel(
      id: 'msg-1',
      senderName: 'Mohamed Ali',
      senderEmail: 'm.ali@mail.com',
      senderPhone: '+20 100 222 3344',
      subject: 'Visa status question',
      body: 'Hello,\n'
          'I applied for the Oman e-Visa last week (EV-30411) and I would '
          'like to know when it will be approved.\n'
          'Thank you,\n'
          'Mohamed',
      preview: 'I applied for the Oman e-Visa last week and I would like to '
          'know when it will be approved.',
      sentAt: DateTime(2026, 12, 9, 9, 2, 11),
      isRead: false,
    ),
    InboxMessageModel(
      id: 'msg-2',
      senderName: 'Laura Smith',
      senderEmail: 'laura.s@mail.com',
      senderPhone: '+44 7700 900 123',
      subject: 'Group trip to Egypt',
      body: 'Hi,\n'
          'We are a group of 6 and would like a quote for a 5-day trip '
          'including hotels.\n'
          'Best regards,\n'
          'Laura',
      preview: 'We are a group of 6 and would like a quote for a 5-day trip '
          'including hotels.',
      sentAt: DateTime(2026, 12, 8, 14, 37, 5),
      isRead: false,
    ),
    InboxMessageModel(
      id: 'msg-3',
      senderName: 'Peter K.',
      senderEmail: 'peter.k@mail.com',
      subject: 'Thank you!',
      body: 'Thanks for the quick help with my flight change, great service.',
      preview: 'Thanks for the quick help with my flight change, great '
          'service.',
      sentAt: DateTime(2026, 12, 5, 18, 12, 44),
      isRead: true,
    ),
    InboxMessageModel(
      id: 'msg-4',
      senderName: 'سارة الحربي',
      senderEmail: 'sara.h@mail.com',
      senderPhone: '+966 55 123 4567',
      subject: 'استفسار عن حجز فندق',
      body: 'السلام عليكم،\n'
          'أرغب في حجز فندق في مسقط لمدة ثلاث ليالٍ في نهاية الشهر، '
          'هل يشمل السعر الإفطار؟\n'
          'شكرًا لكم،\n'
          'سارة',
      preview: 'أرغب في حجز فندق في مسقط لمدة ثلاث ليالٍ في نهاية الشهر، '
          'هل يشمل السعر الإفطار؟',
      sentAt: DateTime(2026, 12, 4, 11, 20, 3),
      isRead: false,
    ),
    InboxMessageModel(
      id: 'msg-5',
      senderName: 'James Carter',
      senderEmail: 'j.carter@mail.com',
      subject: 'Car rental with driver',
      body: 'Do you offer car rentals with a driver in Dubai for two days?',
      preview: 'Do you offer car rentals with a driver in Dubai for two days?',
      sentAt: DateTime(2026, 12, 3, 16, 45, 30),
      isRead: true,
    ),
    InboxMessageModel(
      id: 'msg-6',
      senderName: 'Grace Uwase',
      senderEmail: 'grace.u@mail.com',
      senderPhone: '+250 788 123 456',
      subject: 'Payment failed',
      body: 'My card payment for booking SBT2LM failed twice. '
          'Can I pay by bank transfer instead?',
      preview: 'My card payment for booking SBT2LM failed twice. Can I pay '
          'by bank transfer instead?',
      sentAt: DateTime(2026, 12, 2, 10, 5, 12),
      isRead: true,
    ),
    InboxMessageModel(
      id: 'msg-7',
      senderName: 'Hassan Omar',
      senderEmail: 'hassan.o@mail.com',
      subject: 'Business setup in Oman',
      body: 'I would like to know the documents needed to register a '
          'trading company in Muscat.',
      preview: 'I would like to know the documents needed to register a '
          'trading company in Muscat.',
      sentAt: DateTime(2026, 11, 30, 13, 50, 41),
      isRead: true,
    ),
    InboxMessageModel(
      id: 'msg-8',
      senderName: 'Amina Juma',
      senderEmail: 'amina.j@mail.com',
      subject: 'Change passenger name',
      body: 'There is a typo in the passenger name on ticket '
          '176-2401190415. How can I correct it?',
      preview: 'There is a typo in the passenger name on ticket '
          '176-2401190415. How can I correct it?',
      sentAt: DateTime(2026, 11, 28, 8, 15, 9),
      isRead: true,
    ),
    InboxMessageModel(
      id: 'msg-9',
      senderName: 'Lucas Martin',
      senderEmail: 'lucas.m@mail.com',
      subject: 'Partnership request',
      body: 'We run a travel agency in Lyon and would like to partner with '
          'you on Oman packages.',
      preview: 'We run a travel agency in Lyon and would like to partner '
          'with you on Oman packages.',
      sentAt: DateTime(2026, 11, 25, 17, 30, 22),
      isRead: true,
    ),
  ];

  final Set<String> _readIds = <String>{};

  InboxMessageModel _withReadMark(InboxMessageModel m) =>
      m.isRead || !_readIds.contains(m.id)
          ? m
          : InboxMessageModel(
              id: m.id,
              senderName: m.senderName,
              senderEmail: m.senderEmail,
              senderPhone: m.senderPhone,
              subject: m.subject,
              body: m.body,
              preview: m.preview,
              sentAt: m.sentAt,
              isRead: true,
            );

  List<InboxMessageModel> messages() => _seed.map(_withReadMark).toList();

  InboxMessageModel message(String id) => _withReadMark(
        _seed.firstWhere(
          (m) => m.id == id,
          orElse: () =>
              throw const ServerException(message: 'Message not found.'),
        ),
      );

  void markRead(String id) {
    message(id);
    _readIds.add(id);
  }
}
