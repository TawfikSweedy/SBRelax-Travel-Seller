import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/auth_session_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/sign_in_request_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/sign_up_request_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthSessionModel> signIn(SignInRequestModel request);

  Future<void> signUp(SignUpRequestModel request);

  Future<AuthSessionModel> verifyOtp({
    required String email,
    required String code,
  });

  Future<void> resendOtp({required String email});

  Future<void> forgotPassword({required String email});

  Future<void> verifyResetCode({
    required String email,
    required String code,
  });

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({required this.dioClient});

  final DioClient dioClient;

  // TODO(backend): remove dummy accounts when real auth APIs are ready.
  static const String dummyEmail = 'agent@sbrelax.com';
  static const String dummyManagerEmail = 'manager@sbrelax.com';
  static const String dummyPassword = '123456';
  static const String dummyOtpCode = '1234';

  static bool _isDummy(String email) =>
      email == dummyEmail || email == dummyManagerEmail;

  static String _dummyRole(String email) =>
      email == dummyManagerEmail ? 'manager' : 'agent';

  static AuthSessionModel _dummySession(String email) {
    final isManager = _dummyRole(email) == 'manager';
    return AuthSessionModel(
      accessToken: 'dummy_access_token',
      refreshToken: 'dummy_refresh_token',
      user: UserModel(
        id: isManager ? 'dummy-2' : 'dummy-1',
        firstName: 'SB',
        lastName: isManager ? 'Manager' : 'Agent',
        email: email,
        role: _dummyRole(email),
        companyName: 'SB Relax Travel',
        phone: '+201000000000',
      ),
    );
  }

  @override
  Future<AuthSessionModel> signIn(SignInRequestModel request) async {
    if (_isDummy(request.email) && request.password == dummyPassword) {
      if (_dummyRole(request.email) != request.role) {
        throw ServerException(
          message: 'This account is not registered as ${request.role}.',
          statusCode: 403,
        );
      }
      return _dummySession(request.email);
    }

    final response = await dioClient.post(
      ApiEndpoints.signIn,
      data: request.toJson(),
    );
    final data =
        response.data is Map<String, dynamic> ? response.data['data'] : null;
    return AuthSessionModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  @override
  Future<void> signUp(SignUpRequestModel request) async {
    if (_isDummy(request.email)) {
      return;
    }
    await dioClient.post(
      ApiEndpoints.signUp,
      data: request.toJson(),
    );
  }

  @override
  Future<AuthSessionModel> verifyOtp({
    required String email,
    required String code,
  }) async {
    if (_isDummy(email)) {
      if (code != dummyOtpCode) {
        throw const ServerException(
          message: 'Invalid code. Please check and try again.',
          statusCode: 400,
        );
      }
      return _dummySession(email);
    }

    final response = await dioClient.post(
      ApiEndpoints.otpVerify,
      data: <String, dynamic>{'email': email, 'code': code},
    );
    final data =
        response.data is Map<String, dynamic> ? response.data['data'] : null;
    return AuthSessionModel.fromJson(
      data is Map<String, dynamic> ? data : const <String, dynamic>{},
    );
  }

  @override
  Future<void> resendOtp({required String email}) async {
    if (_isDummy(email)) {
      return;
    }
    await dioClient.post(
      ApiEndpoints.otpResend,
      data: <String, dynamic>{'email': email},
    );
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    if (_isDummy(email)) {
      return;
    }
    await dioClient.post(
      ApiEndpoints.forgotPassword,
      data: <String, dynamic>{'email': email},
    );
  }

  @override
  Future<void> verifyResetCode({
    required String email,
    required String code,
  }) async {
    if (_isDummy(email)) {
      if (code != dummyOtpCode) {
        throw const ServerException(
          message: 'Invalid code. Please check and try again.',
          statusCode: 400,
        );
      }
      return;
    }
    await dioClient.post(
      ApiEndpoints.verifyResetCode,
      data: <String, dynamic>{'email': email, 'code': code},
    );
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    if (_isDummy(email)) {
      return;
    }
    await dioClient.post(
      ApiEndpoints.resetPassword,
      data: <String, dynamic>{
        'email': email,
        'code': code,
        'newPassword': newPassword,
      },
    );
  }
}
