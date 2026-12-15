import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:fieldgrid_mobile/core/storage/storage_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_client.g.dart';

@riverpod
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: const String.fromEnvironment(
        'API_BASE_URL',
        defaultValue: 'https://api.fieldgrid.dev/v1',
      ),
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final storage = ref.read(storageServiceProvider);
        final token = await storage.getToken();
        if (token != null && token.isNotEmpty) {
          final authHeader = token.startsWith('Bearer ')
              ? token
              : 'Bearer $token';
          options.headers['Authorization'] = authHeader;
        }
        return handler.next(options);
      },
    ),
  );

  if (kDebugMode) {
    dio.httpClientAdapter = _CustomHttpClientAdapter();
  }
  dio.interceptors.add(
    LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: false,
      responseHeader: false,
      responseBody: true,
      error: true,
      logPrint: (object) => debugPrint('[DIO LOG]: $object'),
    ),
  );

  return dio;
}

class _CustomHttpClientAdapter extends IOHttpClientAdapter {
  _CustomHttpClientAdapter() {
    createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
  }
}
