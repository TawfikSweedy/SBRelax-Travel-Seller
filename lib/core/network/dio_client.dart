import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/network/auth_interceptor.dart';
import 'package:sb_relax_and_travel_seller/core/network/error_interceptor.dart';
import 'package:sb_relax_and_travel_seller/core/network/language_interceptor.dart';
import 'package:sb_relax_and_travel_seller/core/network/target_country_scope.dart';
import 'package:sb_relax_and_travel_seller/core/observability/talker_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class DioClient {
  DioClient({
    required String baseUrl,
    required ISecureStorageService secureStorageService,
    required ILocalStorageService localStorageService,
    TargetCountryScope? targetCountryScope,
  }) {
    final initialLanguage =
        localStorageService.getString(AppConstants.localeKey) ??
            AppConstants.defaultLocale;

    final baseOptions = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      headers: <String, dynamic>{
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        AppConstants.languageHeader: initialLanguage,
      },
    );

    _dio = Dio(baseOptions);
    final plainClient = Dio(baseOptions);

    _dio.interceptors.addAll(<Interceptor>[
      LanguageInterceptor(localStorageService: localStorageService),
      AuthInterceptor(
        secureStorageService: secureStorageService,
        localStorageService: localStorageService,
        plainClient: plainClient,
      ),
      if (targetCountryScope != null)
        TargetCountryInterceptor(scope: targetCountryScope),
      ErrorInterceptor(),
      TalkerDioLogger(
        talker: TalkerService.instance,
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: true,
          printResponseHeaders: true,
          printRequestData: true,
          printResponseData: true,
        ),
      ),
    ]);
  }

  late final Dio _dio;

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<dynamic>> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<dynamic>> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<Response<dynamic>> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Exception _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.cancel:
      case DioExceptionType.transformTimeout:
        return NetworkException(
          message: e.message ?? 'Network connection failed.',
        );
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final data = e.response?.data;
        final buffer = StringBuffer();

        if (data is Map<String, dynamic>) {
          final mainMessage = data['message']?.toString();
          if (mainMessage != null && mainMessage.isNotEmpty) {
            buffer.write(mainMessage);
          }

          final errors = data['errors'];
          if (errors is List) {
            for (final item in errors) {
              final itemMessage = item is Map<String, dynamic>
                  ? item['message']?.toString()
                  : item?.toString();
              if (itemMessage != null && itemMessage.isNotEmpty) {
                if (buffer.isNotEmpty) {
                  buffer.write('\n');
                }
                buffer.write('• $itemMessage');
              }
            }
          }
        }

        final message = buffer.isNotEmpty
            ? buffer.toString()
            : (e.message ?? 'Server error ($statusCode).');

        return ServerException(
          message: message,
          statusCode: statusCode,
          data: data,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return ServerException(
          message: e.message ?? 'An unexpected server error occurred.',
          statusCode: e.response?.statusCode,
          data: e.response?.data,
        );
    }
  }
}
