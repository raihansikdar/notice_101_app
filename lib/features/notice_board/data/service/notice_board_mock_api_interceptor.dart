import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

/// Serves the local notice JSON as a small fake API through Dio.
class NoticeBoardMockApiInterceptor extends Interceptor {
  List<Map<String, dynamic>>? _notices;
  Future<void>? _loadNoticesFuture;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;
    final isNoticeCollection = path == '/notices';
    final singleReadMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    final isReadAll = path == '/notices/read-all';

    if (!isNoticeCollection && singleReadMatch == null && !isReadAll) {
      handler.next(options);
      return;
    }

    try {
      await _ensureNoticesLoaded();
      final notices = _notices!;

      if (method == 'GET' && isNoticeCollection) {
        // Keep a short delay so the loading state can be seen during the demo.
        await Future<void>.delayed(const Duration(milliseconds: 500));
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
        return;
      }

      if (method == 'POST' && singleReadMatch != null) {
        final id = Uri.decodeComponent(singleReadMatch.group(1)!);
        final noticeIndex = notices.indexWhere((notice) => notice['id'] == id);
        if (noticeIndex == -1) {
          handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              message: 'Notice not found',
              response: Response<Map<String, dynamic>>(
                requestOptions: options,
                statusCode: 404,
                data: {'message': 'Notice not found'},
              ),
            ),
          );
          return;
        }

        notices[noticeIndex]['is_read'] = true;
        handler.resolve(
          Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: 200,
            data: {'id': id, 'is_read': true},
          ),
        );
        return;
      }

      if (method == 'POST' && isReadAll) {
        final updated = notices
            .where((notice) => notice['is_read'] != true)
            .length;
        for (final notice in notices) {
          notice['is_read'] = true;
        }
        handler.resolve(
          Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: 200,
            data: {'updated': updated},
          ),
        );
        return;
      }

      handler.next(options);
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

  Future<void> _ensureNoticesLoaded() {
    return _loadNoticesFuture ??= _loadNotices();
  }

  Future<void> _loadNotices() async {
    final json = await rootBundle.loadString('assets/mock/notices.json');
    final data = jsonDecode(json) as Map<String, dynamic>;
    _notices = List<Map<String, dynamic>>.from(
      (data['notices'] as List).map(
        (notice) => Map<String, dynamic>.from(notice as Map),
      ),
    );
  }
}
