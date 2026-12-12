import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';

import '../../domain/repository/notice_board_repository.dart';
import '../model/notice_board_model_mapper.dart';

class NoticeBoardRepositoryImpl implements NoticeBoardRepository {

  final NoticeBoardRemoteDataSource noticeBoardRemoteDataSource;
  NoticeBoardRepositoryImpl(this.noticeBoardRemoteDataSource);

  @override
  Future<List<NoticeBoardEntity>> getAllNotice() async{

    final models = await noticeBoardRemoteDataSource.getAllNotices();

    return models.map((model) => model.toEntity()).toList();

  }
}
