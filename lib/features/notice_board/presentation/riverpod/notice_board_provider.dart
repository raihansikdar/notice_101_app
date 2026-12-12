import 'package:flutter_riverpod/legacy.dart';
import 'package:dio/dio.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source.dart';
import 'package:notice_101_app/features/notice_board/data/service/notice_board_mock_api_interceptor.dart';
import 'package:notice_101_app/features/notice_board/data/data_source/notice_board_remote_data_source_impl.dart';
import 'package:notice_101_app/features/notice_board/data/repository/notice_board_repository_impl.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/domain/repository/notice_board_repository.dart';
import 'package:notice_101_app/features/notice_board/domain/use_case/notice_board_use_case.dart';
import 'package:notice_101_app/features/notice_board/presentation/riverpod/notice_board_notifier.dart';

final noticeBoardDioProvider = Provider<Dio>((ref) {
  final dio = Dio()..interceptors.add(NoticeBoardMockApiInterceptor());
  ref.onDispose(dio.close);
  return dio;
});

final noticeBoardRemoteDataSourceProvider = Provider<NoticeBoardRemoteDataSource>((ref) {
  final dio = ref.watch(noticeBoardDioProvider);
  return NoticeBoardRemoteDataSourceImpl(dio);
});

final noticeBoardRepositoryProvider = Provider<NoticeBoardRepository>((ref) {
  final remoteDataSource = ref.watch(noticeBoardRemoteDataSourceProvider);
  return NoticeBoardRepositoryImpl(remoteDataSource);
});

final noticeBoardUseCaseProvider = Provider<NoticeBoardUseCase>((ref) {
  final repository = ref.watch(noticeBoardRepositoryProvider);
  return NoticeBoardUseCase(repository);
});

final noticeBoardProvider = StateNotifierProvider<NoticeBoardNotifier,
    AsyncValue<List<NoticeBoardEntity>>>((ref) {
  final useCase = ref.watch(noticeBoardUseCaseProvider);
  return NoticeBoardNotifier(useCase);
});
