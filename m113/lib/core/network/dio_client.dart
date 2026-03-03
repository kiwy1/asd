import 'package:dio/dio.dart';

import '../config/app_config.dart';

Dio createDioClient() {
  final headers = <String, dynamic>{
    'Content-Type': 'application/json',
  };

  if (AppConfig.reqresApiKey.isNotEmpty) {
    headers['x-api-key'] = AppConfig.reqresApiKey;
  }

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: headers,
    ),
  );

  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
    ),
  );

  return dio;
}

