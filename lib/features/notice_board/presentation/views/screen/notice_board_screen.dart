import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_card.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/notice_filter_chips.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  String _selectedFilter = 'All';
  String? _expandedNoticeId;
  final Set<String> _readNoticeIds = {};

  void _openNotice(NoticeCardData notice) {
    setState(() {
      _expandedNoticeId = _expandedNoticeId == notice.id ? null : notice.id;
      _readNoticeIds.add(notice.id);
    });
  }

  static const _previewNotices = [
    NoticeCardData(
      id: 'n_001',
      category: 'classes',
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      icon: Icons.campaign_outlined,
      isUnread: true,
    ),
    NoticeCardData(
      id: 'n_002',
      category: 'general',
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday for the national holiday.',
      bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      icon: Icons.description_outlined,
    ),
    NoticeCardData(
      id: 'n_003',
      category: 'exams',
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
      publishedAt: '16:00:01',
      icon: Icons.campaign_outlined,
      isUnread: true,
    ),
    NoticeCardData(
      id: 'n_004',
      category: 'general',
      titleEn: 'App update available',
      titleBn: 'অ্যাপের নতুন সংস্করণ এসেছে',
      bodyEn: 'Update the app to get the latest fixes and features.',
      bodyBn: 'সর্বশেষ ফিক্স ও ফিচার পেতে অ্যাপ আপডেট করুন।',
      publishedAt: '17:30:00',
      icon: Icons.description_outlined,
    ),
    NoticeCardData(
      id: 'n_005',
      category: 'classes',
      titleEn: 'Live class recording available',
      titleBn: 'লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে',
      bodyEn: "Yesterday's English class recording is now available.",
      bodyBn: 'গতকালের ইংরেজি ক্লাসের রেকর্ডিং এখন পাওয়া যাচ্ছে।',
      publishedAt: '19:00:00',
      icon: Icons.description_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: 'Notices',
          color: context.colors.textPrimaryColor,
          fontWeight: FontWeight.bold,
        ),
        actions: [
          CustomText(
            text: 'Mark all read',
            color: AppColors.noticePrimary,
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
            child: ListView.separated(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
              itemCount: _previewNotices.length,
              itemBuilder: (context, index) {
                final notice = _previewNotices[index];
                return NoticeCard(
                  notice: notice,
                  isUnread:
                      notice.isUnread && !_readNoticeIds.contains(notice.id),
                  isExpanded: _expandedNoticeId == notice.id,
                  onTap: () => _openNotice(notice),
                );
              },
              separatorBuilder: (context, index) => Gap(10.h),
            ),
          )
        ],
      ),
    );
  }
}
