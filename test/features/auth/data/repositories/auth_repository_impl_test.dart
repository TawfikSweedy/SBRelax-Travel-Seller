import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/auth_session_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/sign_in_request_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/models/user_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockSecureStorageService extends Mock implements ISecureStorageService {}

class MockLocalStorageService extends Mock implements ILocalStorageService {}

void main() {
  late MockAuthRemoteDataSource remoteDataSource;
  late MockSecureStorageService secureStorage;
  late MockLocalStorageService localStorage;
  late AuthRepositoryImpl repository;

  const session = AuthSessionModel(
    accessToken: 'access-123',
    refreshToken: 'refresh-456',
    user: UserModel(
      id: '1',
      firstName: 'Yousef',
      lastName: 'Ali',
      email: 'yousef@example.com',
      role: 'agent',
    ),
  );

  setUpAll(() {
    registerFallbackValue(
      const SignInRequestModel(email: '', password: '', role: 'agent'),
    );
  });

  setUp(() {
    remoteDataSource = MockAuthRemoteDataSource();
    secureStorage = MockSecureStorageService();
    localStorage = MockLocalStorageService();
    repository = AuthRepositoryImpl(
      remoteDataSource: remoteDataSource,
      secureStorageService: secureStorage,
      localStorageService: localStorage,
    );

    when(() => secureStorage.writeSecureData(any(), any()))
        .thenAnswer((_) async {});
    when(() => localStorage.setString(any(), any()))
        .thenAnswer((_) async => true);
    when(() => localStorage.setBool(any(), any()))
        .thenAnswer((_) async => true);
  });

  group('AuthRepositoryImpl', () {
    test('signIn returns Success and persists session on success', () async {
      when(() => remoteDataSource.signIn(any()))
          .thenAnswer((_) async => session);

      final result = await repository.signIn(
        email: 'yousef@example.com',
        password: 'password',
        role: 'agent',
      );

      expect(result, isA<Success<AuthSessionEntity>>());
      verify(
        () => secureStorage.writeSecureData(
          AppConstants.accessTokenKey,
          'access-123',
        ),
      ).called(1);
      verify(
        () => localStorage.setBool(AppConstants.isLoggedInKey, true),
      ).called(1);
    });

    test('signIn returns Error(ServerFailure) on ServerException', () async {
      when(() => remoteDataSource.signIn(any())).thenThrow(
        const ServerException(message: 'Invalid credentials', statusCode: 401),
      );

      final result = await repository.signIn(
        email: 'yousef@example.com',
        password: 'wrong',
        role: 'agent',
      );

      expect(
        result,
        const Error<AuthSessionEntity>(
          ServerFailure(message: 'Invalid credentials', code: '401'),
        ),
      );
    });
  });
}
