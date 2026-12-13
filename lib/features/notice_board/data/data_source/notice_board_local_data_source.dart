import 'dart:convert';

import 'package:notice_101_app/core/local_storage/storage_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class NoticeBoardLocalDataSource {
  Future<Map<String, bool>> getReadStates();

  Future<void> saveReadState(String id, bool isRead);

  Future<void> saveReadStates(Map<String, bool> readStates);
}

class NoticeBoardLocalDataSourceImpl implements NoticeBoardLocalDataSource {
  @override
  Future<Map<String, bool>> getReadStates() async {
    final preferences = await SharedPreferences.getInstance();
    final encodedReadStates = preferences.getString(
      StorageConstant.noticeReadState,
    );
    if (encodedReadStates == null) return {};

    final decoded = jsonDecode(encodedReadStates) as Map<String, dynamic>;
    return decoded.map((id, isRead) => MapEntry(id, isRead as bool));
  }

  @override
  Future<void> saveReadState(String id, bool isRead) async {
    await saveReadStates({id: isRead});
  }

  @override
  Future<void> saveReadStates(Map<String, bool> readStates) async {
    final preferences = await SharedPreferences.getInstance();
    final currentReadStates = await getReadStates();
    currentReadStates.addAll(readStates);
    await preferences.setString(
      StorageConstant.noticeReadState,
      jsonEncode(currentReadStates),
    );
  }
}
