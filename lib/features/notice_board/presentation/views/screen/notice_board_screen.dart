import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/presentation/riverpod/notice_board_notifier.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_card.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_filter_chips.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_settings_drawer.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/shimmer_widget.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/empty_screen_widget.dart';

class NoticeBoardScreen extends ConsumerStatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  ConsumerState<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends ConsumerState<NoticeBoardScreen> {
  String _selectedFilter = 'all';
  String? _expandedNoticeId;
  bool _emptyStatePreview = false;

  Future<void> _refreshNotices() {
    return ref.read(noticeBoardProvider.notifier).getNoticeBoardData();
  }

  Future<void> _setEmptyStatePreview(bool enabled) async {
    setState(() {
      _emptyStatePreview = enabled;
      if (enabled) _selectedFilter = 'all';
    });
    await ref.read(noticeBoardProvider.notifier).setEmptyStatePreview(enabled);
  }

  void _openNotice(NoticeCardData notice) {
    setState(() {
      _expandedNoticeId = _expandedNoticeId == notice.id ? null : notice.id;
    });
    if (notice.isUnread) _markNoticeRead(notice.id);
  }

  Future<void> _markNoticeRead(String id) async {
    try {
      await ref.read(noticeBoardProvider.notifier).markAsRead(id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: CustomText(
            text: 'notice_board.error.save'.tr(),
            maxLines: 2,
          ),
          action: SnackBarAction(
            label: 'notice_board.error.retry'.tr(),
            onPressed: () => _markNoticeRead(id),
          ),
        ),
      );
    }
  }

  Future<void> _markAllRead() async {
    try {
      await ref.read(noticeBoardProvider.notifier).markAllRead();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: CustomText(
            text: 'notice_board.error.save'.tr(),
            maxLines: 2,
          ),
          action: SnackBarAction(
            label: 'notice_board.error.retry'.tr(),
            onPressed: _markAllRead,
          ),
        ),
      );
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
      icon: switch (category.toLowerCase()) {
        'classes' => Icons.campaign_outlined,
        'exams' => Icons.assignment_outlined,
        _ => Icons.description_outlined,
      },
      isUnread: !notice.isRead,
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.wifi_off_rounded, size: 36),
          Gap(10.h),
          CustomText(
            text: 'notice_board.error.load'.tr(),
            maxLines: 2,
            textAlign: TextAlign.center,
          ),
          TextButton(
            onPressed: _refreshNotices,
            child: CustomText(
              text: 'notice_board.error.retry'.tr(),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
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
      body: Column(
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
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            if (index.isOdd) return Gap(10.h);
                            final notice = cardData[index ~/ 2];
                            return NoticeCard(
                              notice: notice,
                              isUnread: notice.isUnread,
                              isExpanded: _expandedNoticeId == notice.id,
                              onTap: () => _openNotice(notice),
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
    );
  }
}
