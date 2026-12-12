import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/local_storage/storage_constant.dart';
import '../model/notice_board_model.dart';
import 'notice_board_remote_data_source.dart';

class NoticeBoardRemoteDataSourceImpl implements NoticeBoardRemoteDataSource {
  @override
  Future<List<NoticeBoardModel>> getNotices({bool unreadOnly = false}) async{
    try{
      final String response = await rootBundle.loadString(
        'assets/mock/notices.json',
      );

      // Convert JSON String to List
      final List<dynamic> jsonData = jsonDecode(response);

      // Convert JSON to Model
      return jsonData
          .map((json) => NoticeBoardModel.fromJson(json))
          .toList();

    }catch(e,stackTrace){
      log('Error in getAllCategory: $e');
      log('StackTrace: $stackTrace');

      throw Exception('Something went wrong while fetching categories');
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
