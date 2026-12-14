import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';

class LanguageInterceptor extends Interceptor {
  LanguageInterceptor({required this.localStorageService});

  final ILocalStorageService localStorageService;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final locale = localStorageService.getString(AppConstants.localeKey) ??
        AppConstants.defaultLocale;
    options.headers[AppConstants.languageHeader] = locale;
    handler.next(options);
  }
}
