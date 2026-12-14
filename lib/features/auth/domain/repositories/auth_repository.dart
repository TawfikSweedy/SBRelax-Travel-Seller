import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';

abstract class AuthRepository {
  Future<Result<AuthSessionEntity>> signIn({
    required String email,
    required String password,
    required String role,
  });

  Future<Result<void>> signUp({
    required String firstName,
    required String lastName,
    required String companyName,
    required String phone,
    required String email,
    required String password,
    required String role,
  });

  Future<Result<AuthSessionEntity>> verifyOtp({
    required String email,
    required String code,
  });

  Future<Result<void>> resendOtp({required String email});

  Future<Result<void>> forgotPassword({required String email});

  Future<Result<void>> verifyResetCode({
    required String email,
    required String code,
  });

  Future<Result<void>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });
}
