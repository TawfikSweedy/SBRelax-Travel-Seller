import 'package:dio/dio.dart';
import 'package:sb_relax_and_travel_seller/core/observability/talker_service.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    TalkerService.error(
      '[${err.requestOptions.method}] ${err.requestOptions.uri}',
      err,
      err.stackTrace,
    );
    handler.next(err);
  }
}
