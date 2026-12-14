import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/auth_interceptor.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';

class MockSecureStorageService extends Mock implements ISecureStorageService {}

class MockLocalStorageService extends Mock implements ILocalStorageService {}

typedef AdapterHandler = Future<ResponseBody> Function(
  RequestOptions options,
  Stream<Uint8List>? requestStream,
  Future<void>? cancelFuture,
);

class FakeHttpClientAdapter implements HttpClientAdapter {
  FakeHttpClientAdapter(this._handler);

  final AdapterHandler _handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      _handler(options, requestStream, cancelFuture);
}

ResponseBody _jsonResponse(
  Map<String, dynamic> body, {
  int statusCode = 200,
}) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>[Headers.jsonContentType],
    },
  );
}

void main() {
  late MockSecureStorageService secureStorage;
  late MockLocalStorageService localStorage;

  setUp(() {
    secureStorage = MockSecureStorageService();
    localStorage = MockLocalStorageService();

    when(() => secureStorage.writeSecureData(any(), any()))
        .thenAnswer((_) async {});
    when(() => secureStorage.deleteSecureData(any())).thenAnswer((_) async {});
    when(() => localStorage.remove(any())).thenAnswer((_) async => true);
  });

  Dio createDio(AdapterHandler handler) {
    final adapter = FakeHttpClientAdapter(handler);
    final plainClient = Dio(BaseOptions(baseUrl: ApiEndpoints.defaultBaseUrl))
      ..httpClientAdapter = adapter;

    final dio = Dio(BaseOptions(baseUrl: ApiEndpoints.defaultBaseUrl))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      AuthInterceptor(
        secureStorageService: secureStorage,
        localStorageService: localStorage,
        plainClient: plainClient,
      ),
    );
    return dio;
  }

  group('AuthInterceptor', () {
    test('refreshes token on 401 and retries original request', () async {
      var storedAccessToken = 'old_access';
      when(() => secureStorage.readSecureData(AppConstants.accessTokenKey))
          .thenAnswer((_) async => storedAccessToken);
      when(() => secureStorage.readSecureData(AppConstants.refreshTokenKey))
          .thenAnswer((_) async => 'old_refresh');
      when(
        () => secureStorage.writeSecureData(AppConstants.accessTokenKey, any()),
      ).thenAnswer((invocation) async {
        storedAccessToken = invocation.positionalArguments[1] as String;
      });

      var protectedCalls = 0;
      var refreshCalls = 0;

      final dio = createDio((options, _, __) async {
        if (options.path == '/protected') {
          protectedCalls++;
          if (protectedCalls == 1) {
            return _jsonResponse(
              <String, dynamic>{'message': 'Unauthorized'},
              statusCode: 401,
            );
          }
          expect(options.headers['Authorization'], 'Bearer new_access');
          expect(options.extra[AuthInterceptor.authRetriedExtraKey], isTrue);
          return _jsonResponse(<String, dynamic>{'success': true});
        }
        if (options.path == ApiEndpoints.refreshToken) {
          refreshCalls++;
          return _jsonResponse(<String, dynamic>{
            'success': true,
            'data': <String, dynamic>{
              'accessToken': 'new_access',
              'refreshToken': 'new_refresh',
            },
          });
        }
        return _jsonResponse(<String, dynamic>{}, statusCode: 404);
      });

      final response = await dio.get<dynamic>('/protected');

      expect(response.statusCode, 200);
      expect(refreshCalls, 1);
      expect(protectedCalls, 2);
      verify(
        () => secureStorage.writeSecureData(
          AppConstants.accessTokenKey,
          'new_access',
        ),
      ).called(1);
      verify(
        () => secureStorage.writeSecureData(
          AppConstants.refreshTokenKey,
          'new_refresh',
        ),
      ).called(1);
    });

    test('clears session when refresh returns 401', () async {
      when(() => secureStorage.readSecureData(AppConstants.accessTokenKey))
          .thenAnswer((_) async => 'old_access');
      when(() => secureStorage.readSecureData(AppConstants.refreshTokenKey))
          .thenAnswer((_) async => 'expired_refresh');

      final dio = createDio((options, _, __) async {
        if (options.path == '/protected') {
          return _jsonResponse(
            <String, dynamic>{'message': 'Unauthorized'},
            statusCode: 401,
          );
        }
        if (options.path == ApiEndpoints.refreshToken) {
          return _jsonResponse(
            <String, dynamic>{'message': 'Invalid refresh token'},
            statusCode: 401,
          );
        }
        return _jsonResponse(<String, dynamic>{}, statusCode: 404);
      });

      await expectLater(
        () => dio.get<dynamic>('/protected'),
        throwsA(isA<DioException>()),
      );

      verify(
        () => secureStorage.deleteSecureData(AppConstants.accessTokenKey),
      ).called(1);
      verify(
        () => secureStorage.deleteSecureData(AppConstants.refreshTokenKey),
      ).called(1);
      verify(() => localStorage.remove(AppConstants.userDataKey)).called(1);
      verify(() => localStorage.remove(AppConstants.isLoggedInKey)).called(1);
      verify(() => localStorage.remove(AppConstants.userRoleKey)).called(1);
    });

    test('keeps session when refresh fails with network error', () async {
      when(() => secureStorage.readSecureData(AppConstants.accessTokenKey))
          .thenAnswer((_) async => 'old_access');
      when(() => secureStorage.readSecureData(AppConstants.refreshTokenKey))
          .thenAnswer((_) async => 'valid_refresh');

      final dio = createDio((options, _, __) async {
        if (options.path == '/protected') {
          return _jsonResponse(
            <String, dynamic>{'message': 'Unauthorized'},
            statusCode: 401,
          );
        }
        if (options.path == ApiEndpoints.refreshToken) {
          throw DioException.connectionError(
            requestOptions: options,
            reason: 'No internet',
          );
        }
        return _jsonResponse(<String, dynamic>{}, statusCode: 404);
      });

      await expectLater(
        () => dio.get<dynamic>('/protected'),
        throwsA(isA<DioException>()),
      );

      verifyNever(() => secureStorage.deleteSecureData(any()));
      verifyNever(() => localStorage.remove(any()));
    });

    test('does not refresh when sign-in returns 401', () async {
      when(() => secureStorage.readSecureData(AppConstants.accessTokenKey))
          .thenAnswer((_) async => null);

      var refreshCalled = false;
      final dio = createDio((options, _, __) async {
        if (options.path == ApiEndpoints.signIn) {
          return _jsonResponse(
            <String, dynamic>{'message': 'Invalid credentials'},
            statusCode: 401,
          );
        }
        if (options.path == ApiEndpoints.refreshToken) {
          refreshCalled = true;
        }
        return _jsonResponse(<String, dynamic>{}, statusCode: 404);
      });

      await expectLater(
        () => dio.post<dynamic>(ApiEndpoints.signIn),
        throwsA(isA<DioException>()),
      );

      expect(refreshCalled, isFalse);
    });

    test('reuses stored token if already refreshed concurrently', () async {
      var readCount = 0;
      when(() => secureStorage.readSecureData(AppConstants.accessTokenKey))
          .thenAnswer((_) async {
        readCount++;
        return readCount == 1 ? 'old_access' : 'already_refreshed_access';
      });

      var refreshCalled = false;
      var retryHeader = '';
      final dio = createDio((options, _, __) async {
        if (options.path == '/protected') {
          if (options.extra[AuthInterceptor.authRetriedExtraKey] == true) {
            retryHeader = options.headers['Authorization'].toString();
            return _jsonResponse(<String, dynamic>{'success': true});
          }
          return _jsonResponse(
            <String, dynamic>{'message': 'Unauthorized'},
            statusCode: 401,
          );
        }
        if (options.path == ApiEndpoints.refreshToken) {
          refreshCalled = true;
        }
        return _jsonResponse(<String, dynamic>{}, statusCode: 404);
      });

      final response = await dio.get<dynamic>('/protected');

      expect(response.statusCode, 200);
      expect(refreshCalled, isFalse);
      expect(retryHeader, 'Bearer already_refreshed_access');
    });

    test('does not retry a second time if already retried', () async {
      when(() => secureStorage.readSecureData(AppConstants.accessTokenKey))
          .thenAnswer((_) async => 'old_access');

      var refreshCalled = false;
      final dio = createDio((options, _, __) async {
        if (options.path == ApiEndpoints.refreshToken) {
          refreshCalled = true;
        }
        return _jsonResponse(
          <String, dynamic>{'message': 'Unauthorized'},
          statusCode: 401,
        );
      });

      await expectLater(
        () => dio.get<dynamic>(
          '/protected',
          options: Options(
            extra: <String, dynamic>{
              AuthInterceptor.authRetriedExtraKey: true,
            },
          ),
        ),
        throwsA(isA<DioException>()),
      );

      expect(refreshCalled, isFalse);
    });
  });
}
