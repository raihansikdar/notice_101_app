import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';

import '../model/notice_board_model.dart';
import 'notice_board_remote_data_source.dart';

class NoticeBoardRemoteDataSourceImpl implements NoticeBoardRemoteDataSource {
  @override
  Future<List<NoticeBoardModel>> getAllNotices({bool unreadOnly = false}) async{
    try{
      final String response = await rootBundle.loadString(
        'assets/mock/notices.json',
      );

      // The JSON root is an object; the notice array is under `notices`.
      final decoded = jsonDecode(response) as Map<String, dynamic>;
      final jsonData = decoded['notices'] as List<dynamic>;


      // Convert JSON to Model
      final notices = jsonData
          .map((json) => NoticeBoardModel.fromJson(json))
          .toList();

      if (unreadOnly) {
        return notices.where((notice) => notice.isRead != true).toList();
      }

      log('Notices: $notices');

      return notices;

    }catch(e,stackTrace){
      log('Error in getAllNotices: $e');
      log('StackTrace: $stackTrace');

      throw Exception('Something went wrong while fetching notices');
    }
  }

  @override
  Future<int> markAllRead() {
    throw UnimplementedError();
  }

  @override
  Future<NoticeBoardModel> markAsRead(String id) {
    throw UnimplementedError();
  }

}
