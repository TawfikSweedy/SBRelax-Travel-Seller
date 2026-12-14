import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this.secureStorageService,
    required this.localStorageService,
    required this.plainClient,
  });

  static const String authRetriedExtraKey = 'auth_retried';

  final ISecureStorageService secureStorageService;
  final ILocalStorageService localStorageService;
  final Dio plainClient;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final options = err.requestOptions;
    final alreadyRetried = options.extra[authRetriedExtraKey] == true;
    final isAuthFlowPath =
        options.path.startsWith('/auth/') && options.path != ApiEndpoints.me;

    if (statusCode != 401 || alreadyRetried || isAuthFlowPath) {
      handler.next(err);
      return;
    }

    final sentHeader = options.headers['Authorization']?.toString();
    final sentToken = sentHeader != null && sentHeader.startsWith('Bearer ')
        ? sentHeader.substring(7)
        : null;

    final currentStoredToken =
        await secureStorageService.readSecureData(AppConstants.accessTokenKey);

    if (currentStoredToken != null &&
        currentStoredToken.isNotEmpty &&
        currentStoredToken != sentToken) {
      await _retryWithToken(options, currentStoredToken, handler, err);
      return;
    }

    final refreshToken =
        await secureStorageService.readSecureData(AppConstants.refreshTokenKey);
    if (refreshToken == null || refreshToken.isEmpty) {
      handler.next(err);
      return;
    }

    try {
      final refreshResponse = await plainClient.post<dynamic>(
        ApiEndpoints.refreshToken,
        data: <String, dynamic>{'refreshToken': refreshToken},
      );

      final body = refreshResponse.data;
      final data = body is Map<String, dynamic> ? body['data'] : null;
      if (data is! Map<String, dynamic>) {
        handler.next(err);
        return;
      }

      final newAccessToken = data['accessToken']?.toString();
      final newRefreshToken = data['refreshToken']?.toString();

      if (newAccessToken == null || newAccessToken.isEmpty) {
        handler.next(err);
        return;
      }

      await secureStorageService.writeSecureData(
        AppConstants.accessTokenKey,
        newAccessToken,
      );
      if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
        await secureStorageService.writeSecureData(
          AppConstants.refreshTokenKey,
          newRefreshToken,
        );
      }

      await _retryWithToken(options, newAccessToken, handler, err);
    } on DioException catch (refreshErr) {
      final refreshStatus = refreshErr.response?.statusCode;
      if (refreshStatus == 400 ||
          refreshStatus == 401 ||
          refreshStatus == 403) {
        await _clearSession();
      }
      handler.next(err);
    } catch (_) {
      handler.next(err);
    }
  }

  Future<void> _retryWithToken(
    RequestOptions options,
    String token,
    ErrorInterceptorHandler handler,
    DioException originalError,
  ) async {
    options.headers['Authorization'] = 'Bearer $token';
    options.extra[authRetriedExtraKey] = true;
    try {
      final response = await plainClient.fetch<dynamic>(options);
      handler.resolve(response);
    } on DioException catch (retryErr) {
      handler.next(retryErr);
    } catch (_) {
      handler.next(originalError);
    }
  }

  Future<void> _clearSession() async {
    await secureStorageService.deleteSecureData(AppConstants.accessTokenKey);
    await secureStorageService.deleteSecureData(AppConstants.refreshTokenKey);
    await localStorageService.remove(AppConstants.userDataKey);
    await localStorageService.remove(AppConstants.isLoggedInKey);
    await localStorageService.remove(AppConstants.userRoleKey);
  }
}
