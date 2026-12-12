import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/domain/entities/notice_board_entities.dart';
import 'package:notice_101_app/features/notice_board/presentation/riverpod/notice_board_notifier.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_card.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_filter_chips.dart';

class NoticeBoardScreen extends ConsumerStatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  ConsumerState<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends ConsumerState<NoticeBoardScreen> {
  String _selectedFilter = 'All';
  String? _expandedNoticeId;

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
          content: const Text('Could not save read status.'),
          action: SnackBarAction(
            label: 'Retry',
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
          content: const Text('Could not save read status.'),
          action: SnackBarAction(
            label: 'Retry',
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

  @override
  Widget build(BuildContext context) {
    final noticesState = ref.watch(noticeBoardProvider);

    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: 'Notices',
          color: context.colors.textPrimaryColor,
          fontWeight: FontWeight.bold,
        ),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: CustomText(
              text: 'Mark all read',
              color: AppColors.noticePrimary,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          NoticeFilterChips(
            selectedFilter: _selectedFilter,
            onFilterSelected: (filter) => setState(() => _selectedFilter = filter),
          ),
          Expanded(
            child: noticesState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Could not load notices.'),
                    TextButton(
                      onPressed: () => ref
                          .read(noticeBoardProvider.notifier)
                          .getNoticeBoardData(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
              data: (notices) {
                final cardData = notices
                    .asMap()
                    .entries
                    .map((entry) => _toCardData(entry.value, entry.key))
                    .where((notice) {
                      switch (_selectedFilter) {
                        case 'Unread':
                          return notice.isUnread;
                        case 'Exams':
                          return notice.category.toLowerCase() == 'exams';
                        case 'Classes':
                          return notice.category.toLowerCase() == 'classes';
                        default:
                          return true;
                      }
                    })
                    .toList();

                if (cardData.isEmpty) {
                  return const Center(child: Text('No notices found.'));
                }

                return ListView.separated(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                  itemCount: cardData.length,
                  itemBuilder: (context, index) {
                    final notice = cardData[index];
                    return NoticeCard(
                      notice: notice,
                      isUnread: notice.isUnread,
                      isExpanded: _expandedNoticeId == notice.id,
                      onTap: () => _openNotice(notice),
                    );
                  },
                  separatorBuilder: (context, index) => Gap(10.h),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
