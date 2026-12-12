import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

/// Serves the local notice JSON as a small fake API through Dio.
class NoticeBoardMockApiInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.path != '/notices' || options.method.toUpperCase() != 'GET') {
      handler.next(options);
      return;
    }

    try {
      // Keep a short delay so the loading state can be seen during the demo.
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final json = await rootBundle.loadString('assets/mock/notices.json');
      final data = jsonDecode(json) as Map<String, dynamic>;
      final notices = List<Map<String, dynamic>>.from(data['notices'] as List);

      final filteredNotices = options.queryParameters['filter'] == 'unread'
          ? notices.where((notice) => notice['is_read'] != true).toList()
          : notices;

      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'server_time': DateTime.now().toIso8601String(),
            'notices': filteredNotices,
          },
        ),
      );
    } catch (error) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          message: 'Failed to load mock notices',
        ),
      );
    }
  }
}
