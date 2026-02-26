import 'package:dio/dio.dart';

class CacheInterceptor extends Interceptor {
  final Map<String, CachedResponse> _cache = {};
  static const _maxCacheSize = 50;
  static const _maxAge = Duration(minutes: 5);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    if (options.method != 'GET') {
      handler.next(options);
      return;
    }

    final key = '${options.uri}';
    final cached = _cache[key];

    if (cached != null && !cached.isExpired) {
      handler.resolve(
        Response(
          requestOptions: options,
          data: cached.data,
          statusCode: 200,
        ),
      );
      return;
    }

    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    if (response.requestOptions.method == 'GET' && response.data != null) {
      final key = '${response.requestOptions.uri}';
      _cache[key] = CachedResponse(response.data!, DateTime.now());

      if (_cache.length > _maxCacheSize) {
        final oldest = _cache.entries
            .reduce((a, b) => a.value.cachedAt.isBefore(b.value.cachedAt) ? a : b);
        _cache.remove(oldest.key);
      }
    }
    handler.next(response);
  }
}

class CachedResponse {
  CachedResponse(this.data, this.cachedAt);

  final dynamic data;
  final DateTime cachedAt;

  bool get isExpired =>
      DateTime.now().difference(cachedAt) > CacheInterceptor._maxAge;
}
