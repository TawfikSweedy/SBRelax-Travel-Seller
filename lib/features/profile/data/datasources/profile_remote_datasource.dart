import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/profile/data/models/seller_profile_model.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';

abstract class ProfileRemoteDataSource {
  Future<SellerProfile> getProfile();

  Future<ProfileUpdateResult> updateContact({
    required String email,
    required String phone,
  });

  Future<SellerProfile> verifyEmailChange({
    required String email,
    required String code,
  });

  Future<void> resendEmailChangeCode({required String email});

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<void> sendContactMessage(ContactMessage message);

  Future<void> signOut();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl({
    required this.dioClient,
    required this.secureStorageService,
  });

  final DioClient dioClient;
  final ISecureStorageService secureStorageService;

  // TODO(backend): remove dummy data when the profile APIs are ready.
  static const String dummyCode = '1234';
  static const String dummyPassword = '123456';
  SellerProfile _dummy = SellerProfile(
    fullName: 'Yousef Hassan',
    email: 'design@test.com',
    phone: '+968 9999 9999',
    companyName: 'Hhunters Travel',
    role: 'agent',
    isVerifiedPartner: true,
    memberSince: DateTime(2026, 10, 10),
  );
  String? _dummyPhone;

  Future<bool> _isDummySession() async {
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    return token == 'dummy_access_token';
  }

  @override
  Future<SellerProfile> getProfile() async {
    if (await _isDummySession()) return _dummy;
    final response = await dioClient.get(ApiEndpoints.profile);
    return SellerProfileModel.fromJson(_data(response.data));
  }

  @override
  Future<ProfileUpdateResult> updateContact({
    required String email,
    required String phone,
  }) async {
    if (await _isDummySession()) {
      final emailChanged = email != _dummy.email;
      if (emailChanged) {
        // The phone is saved together with the email once it's verified.
        _dummyPhone = phone;
        return ProfileUpdateResult(profile: _dummy, pendingEmail: email);
      }
      _dummy = _dummy.copyWith(phone: phone);
      return ProfileUpdateResult(profile: _dummy);
    }
    final response = await dioClient.put(
      ApiEndpoints.profile,
      data: <String, dynamic>{'email': email, 'phone': phone},
    );
    final json = _data(response.data);
    final pending = json['pendingEmail']?.toString();
    return ProfileUpdateResult(
      profile: SellerProfileModel.fromJson(
        json['profile'] is Map<String, dynamic>
            ? json['profile'] as Map<String, dynamic>
            : json,
      ),
      pendingEmail: pending == null || pending.isEmpty ? null : pending,
    );
  }

  @override
  Future<SellerProfile> verifyEmailChange({
    required String email,
    required String code,
  }) async {
    if (await _isDummySession()) {
      if (code != dummyCode) {
        throw const ServerException(
          message: 'Invalid code. Please check and try again.',
          statusCode: 400,
        );
      }
      _dummy = _dummy.copyWith(email: email, phone: _dummyPhone);
      _dummyPhone = null;
      return _dummy;
    }
    final response = await dioClient.post(
      ApiEndpoints.verifyEmailChange,
      data: <String, dynamic>{'email': email, 'code': code},
    );
    return SellerProfileModel.fromJson(_data(response.data));
  }

  @override
  Future<void> resendEmailChangeCode({required String email}) async {
    if (await _isDummySession()) return;
    await dioClient.post(
      ApiEndpoints.resendEmailChangeCode,
      data: <String, dynamic>{'email': email},
    );
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (await _isDummySession()) {
      if (currentPassword != dummyPassword) {
        throw const ServerException(
          message: 'Your current password is incorrect.',
          statusCode: 400,
        );
      }
      return;
    }
    await dioClient.post(
      ApiEndpoints.changePassword,
      data: <String, dynamic>{
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );
  }

  @override
  Future<void> sendContactMessage(ContactMessage message) async {
    if (await _isDummySession()) return;
    await dioClient.post(ApiEndpoints.contactMessages, data: message.toJson());
  }

  @override
  Future<void> signOut() async {
    if (await _isDummySession()) return;
    await dioClient.post(ApiEndpoints.signOut);
  }

  Map<String, dynamic> _data(dynamic body) {
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      return data is Map<String, dynamic> ? data : body;
    }
    return const <String, dynamic>{};
  }
}
