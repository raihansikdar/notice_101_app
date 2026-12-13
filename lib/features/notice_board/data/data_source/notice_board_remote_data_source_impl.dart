import 'dart:developer';

import 'package:dio/dio.dart';

import '../model/notice_board_model.dart';
import 'notice_board_remote_data_source.dart';

class NoticeBoardRemoteDataSourceImpl implements NoticeBoardRemoteDataSource {
  NoticeBoardRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<NoticeBoardModel>> getAllNotices({
    bool unreadOnly = false,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );

      final jsonData = response.data?['notices'] as List<dynamic>? ?? [];
      final notices = jsonData
          .map((json) => NoticeBoardModel.fromJson(json))
          .toList();

      log('Notices: $notices');
      return notices;
    } catch (e, stackTrace) {
      log('Error in getAllNotices: $e');
      log('StackTrace: $stackTrace');
      rethrow;
    }
  }

  @override
  Future<int> markAllRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return response.data?['updated'] as int? ?? 0;
  }

  @override
  Future<NoticeBoardModel> markAsRead(String id) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/notices/${Uri.encodeComponent(id)}/read',
    );
    return NoticeBoardModel.fromJson(response.data ?? const {});
  }
}
