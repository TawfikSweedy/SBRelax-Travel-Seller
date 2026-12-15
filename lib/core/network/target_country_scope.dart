import 'package:dio/dio.dart';

/// The Manager app's "Target Country": admin data is narrowed to it.
///
/// Set from the Target Country sheet; `null` means every country.
class TargetCountryScope {
  String? code;
}

/// Adds `country=<code>` to admin GET requests while a target country is
/// picked, so every Manager list follows the same filter.
class TargetCountryInterceptor extends Interceptor {
  TargetCountryInterceptor({required this.scope});

  final TargetCountryScope scope;

  /// Admin lookups that are not narrowed by country.
  static const List<String> _unscopedPrefixes = <String>[
    '/admin/countries',
    '/admin/team',
  ];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final code = scope.code;
    if (code != null &&
        options.method.toUpperCase() == 'GET' &&
        options.path.startsWith('/admin/') &&
        !_unscopedPrefixes.any(options.path.startsWith) &&
        !options.queryParameters.containsKey('country')) {
      options.queryParameters = <String, dynamic>{
        ...options.queryParameters,
        'country': code,
      };
    }
    handler.next(options);
  }
}
