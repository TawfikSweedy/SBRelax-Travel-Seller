import 'dart:convert';

import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/auth_session_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/sign_in_request_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/sign_up_request_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/user_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorageService,
    required this.localStorageService,
  });

  final AuthRemoteDataSource remoteDataSource;
  final ISecureStorageService secureStorageService;
  final ILocalStorageService localStorageService;

  @override
  Future<Result<AuthSessionEntity>> signIn({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final session = await remoteDataSource.signIn(
        SignInRequestModel(email: email, password: password, role: role),
      );
      await _persistSession(session);
      return Success<AuthSessionEntity>(session);
    } on ServerException catch (e) {
      return Error<AuthSessionEntity>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<AuthSessionEntity>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<AuthSessionEntity>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> signUp({
    required String firstName,
    required String lastName,
    required String companyName,
    required String phone,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      await remoteDataSource.signUp(
        SignUpRequestModel(
          firstName: firstName,
          lastName: lastName,
          companyName: companyName,
          phone: phone,
          email: email,
          password: password,
          role: role,
        ),
      );
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<AuthSessionEntity>> verifyOtp({
    required String email,
    required String code,
  }) async {
    try {
      final session = await remoteDataSource.verifyOtp(
        email: email,
        code: code,
      );
      await _persistSession(session);
      return Success<AuthSessionEntity>(session);
    } on ServerException catch (e) {
      return Error<AuthSessionEntity>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<AuthSessionEntity>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<AuthSessionEntity>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> resendOtp({required String email}) async {
    try {
      await remoteDataSource.resendOtp(email: email);
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> forgotPassword({required String email}) async {
    try {
      await remoteDataSource.forgotPassword(email: email);
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> verifyResetCode({
    required String email,
    required String code,
  }) async {
    try {
      await remoteDataSource.verifyResetCode(email: email, code: code);
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  @override
  Future<Result<void>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    try {
      await remoteDataSource.resetPassword(
        email: email,
        code: code,
        newPassword: newPassword,
      );
      return const Success<void>(null);
    } on ServerException catch (e) {
      return Error<void>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<void>(NetworkFailure(message: e.message));
    } catch (_) {
      return const Error<void>(UnexpectedFailure());
    }
  }

  Future<void> _persistSession(AuthSessionModel session) async {
    await secureStorageService.writeSecureData(
      AppConstants.accessTokenKey,
      session.accessToken,
    );
    await secureStorageService.writeSecureData(
      AppConstants.refreshTokenKey,
      session.refreshToken,
    );
    final user = session.user;
    if (user is UserModel) {
      await localStorageService.setString(
        AppConstants.userDataKey,
        jsonEncode(user.toJson()),
      );
    }
    await localStorageService.setBool(AppConstants.isLoggedInKey, true);
    await localStorageService.setString(
      AppConstants.userRoleKey,
      session.user.role,
    );
  }
}
