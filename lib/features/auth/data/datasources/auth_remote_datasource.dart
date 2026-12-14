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

  // TODO(backend): remove dummy account when real auth APIs are ready.
  static const String dummyEmail = 'agent@sbrelax.com';
  static const String dummyPassword = '123456';
  static const String dummyOtpCode = '1234';

  @override
  Future<AuthSessionModel> signIn(SignInRequestModel request) async {
    if (request.email == dummyEmail && request.password == dummyPassword) {
      return AuthSessionModel(
        accessToken: 'dummy_access_token',
        refreshToken: 'dummy_refresh_token',
        user: UserModel(
          id: 'dummy-1',
          firstName: 'SB',
          lastName: 'Agent',
          email: dummyEmail,
          role: request.role,
          companyName: 'SB Relax Travel',
          phone: '+201000000000',
        ),
      );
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
    if (request.email == dummyEmail) {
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
    if (email == dummyEmail) {
      if (code != dummyOtpCode) {
        throw const ServerException(
          message: 'Invalid code. Please check and try again.',
          statusCode: 400,
        );
      }
      return const AuthSessionModel(
        accessToken: 'dummy_access_token',
        refreshToken: 'dummy_refresh_token',
        user: UserModel(
          id: 'dummy-1',
          firstName: 'SB',
          lastName: 'Agent',
          email: dummyEmail,
          role: 'agent',
          companyName: 'SB Relax Travel',
          phone: '+201000000000',
        ),
      );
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
    if (email == dummyEmail) {
      return;
    }
    await dioClient.post(
      ApiEndpoints.otpResend,
      data: <String, dynamic>{'email': email},
    );
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    if (email == dummyEmail) {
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
    if (email == dummyEmail) {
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
    if (email == dummyEmail) {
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
