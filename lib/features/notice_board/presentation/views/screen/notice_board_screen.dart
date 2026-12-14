import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/presentation/riverpod/notice_board_notifier.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_card.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_filter_chips.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_settings_drawer.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/shimmer_widget.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/empty_screen_widget.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/offline_screen.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_save_error_snack_bar.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_status_undo_snack_bar.dart';

import 'dart:async';

import '../../../../../core/component/flutter_smart_exit/flutter_smart_exit.dart';

class NoticeBoardScreen extends ConsumerStatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  ConsumerState<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends ConsumerState<NoticeBoardScreen> {
  String _selectedFilter = 'all';
  String? _expandedNoticeId;
  bool _emptyStatePreview = false;
  final Set<String> _swipedNoticeIds = {};

  Future<void> _refreshNotices() {
    _swipedNoticeIds.clear();
    return ref.read(noticeBoardProvider.notifier).getNoticeBoardData();
  }

  Future<void> _setEmptyStatePreview(bool enabled) async {
    setState(() {
      _emptyStatePreview = enabled;
      if (enabled) _selectedFilter = 'all';
    });
    await ref.read(noticeBoardProvider.notifier).setEmptyStatePreview(enabled);
  }

  Future<void> _handleNoticeSwipe(NoticeCardData notice) async {
    final previousIsRead = !notice.isUnread;
    final nextIsRead = notice.isUnread;
    setState(() => _swipedNoticeIds.add(notice.id));

    try {
      await ref
          .read(noticeBoardProvider.notifier)
          .setReadStatus(notice.id, nextIsRead);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        NoticeStatusUndoSnackBar(
          message:
              (nextIsRead
                      ? 'notice_board.swipe.marked_read'
                      : 'notice_board.swipe.marked_unread')
                  .tr(),
          onUndo: () => unawaited(_undoNoticeSwipe(notice.id, previousIsRead)),
        ),
      );
    } catch (_) {
      if (mounted) setState(() => _swipedNoticeIds.remove(notice.id));
      _showSaveErrorSnackBar(onRetry: () => _handleNoticeSwipe(notice));
    }
  }

  Future<void> _undoNoticeSwipe(String id, bool previousIsRead) async {
    try {
      await ref
          .read(noticeBoardProvider.notifier)
          .setReadStatus(id, previousIsRead);
      if (mounted) setState(() => _swipedNoticeIds.remove(id));
    } catch (_) {
      if (mounted) setState(() => _swipedNoticeIds.remove(id));
      _showSaveErrorSnackBar(
        onRetry: () => _undoNoticeSwipe(id, previousIsRead),
      );
    }
  }

  void _openNotice(NoticeCardData notice) {
    setState(() {
      _expandedNoticeId = _expandedNoticeId == notice.id ? null : notice.id;
    });
    if (notice.isUnread) _markNoticeRead(notice.id);
  }

  void _showSaveErrorSnackBar({required VoidCallback onRetry}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(NoticeSaveErrorSnackBar(onRetry: onRetry));
  }

  Future<void> _markNoticeRead(String id) async {
    try {
      await ref.read(noticeBoardProvider.notifier).markAsRead(id);
    } catch (_) {
      _showSaveErrorSnackBar(onRetry: () => _markNoticeRead(id));
    }
  }

  Future<void> _markAllRead() async {
    try {
      await ref.read(noticeBoardProvider.notifier).markAllRead();
    } catch (_) {
      _showSaveErrorSnackBar(onRetry: _markAllRead);
    }
  }

  NoticeCardData _toCardData(NoticeBoardEntity notice, int index) {
    final category = notice.category ?? 'general';
    return NoticeCardData(
      id: notice.id ?? 'notice_$index',
      category: category,
      titleEn: notice.titleEn ?? '',
      titleBn: notice.titleBn ?? '',
      bodyEn: notice.bodyEn ?? '',
      bodyBn: notice.bodyBn ?? '',
      publishedAt: notice.publishedAt ?? '',
      attachmentUrl: notice.attachmentUrl,
      icon: switch (category.toLowerCase()) {
        'classes' => Icons.campaign_outlined,
        'exams' => Icons.assignment_outlined,
        _ => Icons.description_outlined,
      },
      isUnread: !notice.isRead,
    );
  }

  Widget _buildErrorState() {
    return OfflineScreen(onRetry: _refreshNotices);
  }

  @override
  Widget build(BuildContext context) {
    final noticesState = ref.watch(noticeBoardProvider);
    final unreadCount =
        noticesState.value?.where((notice) => !notice.isRead).length ?? 0;

    return Scaffold(
      drawer: NoticeSettingsDrawer(
        isEmptyStatePreview: _emptyStatePreview,
        onEmptyStatePreviewChanged: _setEmptyStatePreview,
      ),
      appBar: AppBar(
        title: CustomText(
          text: 'notice_board.title'.tr(),
          color: context.colors.textPrimaryColor,
          fontWeight: FontWeight.bold,
        ),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: CustomText(
              text: 'notice_board.mark_all_read'.tr(),
              color: AppColors.noticePrimary,
            ),
          ),
        ],
      ),
      body: FlutterSmartExit(
        exitType: ExitType.bottomSheetExit,
        backgroundColor: context.colors.cardColor,
        cancelButtonTextStyle: TextStyle(color: context.colors.textPrimaryColor),
        child: Column(
          children: [
            NoticeFilterChips(
              selectedFilter: _selectedFilter,
              unreadCount: unreadCount,
              onFilterSelected: (filter) =>
                  setState(() => _selectedFilter = filter),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshNotices,
                child: noticesState.when(
                  loading: () => CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: true,
                        child: const ShimmerWidget(),
                      ),
                    ],
                  ),
                  error: (error, stackTrace) => CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _buildErrorState(),
                      ),
                    ],
                  ),
                  data: (notices) {
                    final cardData = notices
                        .asMap()
                        .entries
                        .map((entry) => _toCardData(entry.value, entry.key))
                        .where((notice) {
                          if (_swipedNoticeIds.contains(notice.id)) return false;
                          switch (_selectedFilter) {
                            case 'unread':
                              return notice.isUnread;
                            case 'exams':
                              return notice.category.toLowerCase() == 'exams';
                            case 'classes':
                              return notice.category.toLowerCase() == 'classes';
                            default:
                              return true;
                          }
                        })
                        .toList();

                    if (cardData.isEmpty) {
                      return CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: EmptyScreenWidget(
                              isUnreadFilter: _selectedFilter == 'unread',
                            ),
                          ),
                        ],
                      );
                    }

                    return CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            16.w,
                            0,
                            16.w,
                            MediaQuery.of(context).padding.bottom + 32.h,
                          ),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              if (index.isOdd) return Gap(10.h);
                              final notice = cardData[index ~/ 2];
                              return Dismissible(
                                key: ValueKey('notice-swipe-${notice.id}'),
                                direction: notice.isUnread
                                    ? DismissDirection.startToEnd
                                    : DismissDirection.endToStart,
                                background: CustomContainerComponent(
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                                  backgroundColor: AppColors.noticePrimary,
                                  borderRadius: BorderRadius.circular(16.r),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.mark_email_read_outlined,
                                        color: AppColors.whiteColor,
                                        size: 20.sp,
                                      ),
                                      Gap(8.w),
                                      CustomText(
                                        text: 'notice_board.swipe.mark_as_read'
                                            .tr(),
                                        maxLines: 1,
                                        color: AppColors.whiteColor,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                ),
                                secondaryBackground: CustomContainerComponent(
                                  alignment: Alignment.centerRight,
                                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                                  backgroundColor: AppColors.noticePrimary,
                                  borderRadius: BorderRadius.circular(16.r),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.mark_email_unread_outlined,
                                        color: AppColors.whiteColor,
                                        size: 20.sp,
                                      ),
                                      Gap(8.w),
                                      CustomText(
                                        text:
                                            'notice_board.swipe.mark_as_unread'
                                                .tr(),
                                        maxLines: 1,
                                        color: AppColors.whiteColor,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                ),
                                onDismissed: (_) => _handleNoticeSwipe(notice),
                                child: NoticeCard(
                                  notice: notice,
                                  isUnread: notice.isUnread,
                                  isExpanded: _expandedNoticeId == notice.id,
                                  onTap: () => _openNotice(notice),
                                ),
                              );
                            }, childCount: cardData.length * 2 - 1),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
