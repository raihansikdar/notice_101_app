import 'package:notice_101_app/core/core.dart';

class NoticeCardData {
  const NoticeCardData({
    required this.id,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.category,
    required this.icon,
    this.isUnread = false,
  });

  final String id;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final String publishedAt;
  final String category;
  final IconData icon;
  final bool isUnread;
}

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.isUnread,
    required this.isExpanded,
    this.onTap,
    super.key,
  });

  final NoticeCardData notice;
  final bool isUnread;
  final bool isExpanded;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isBangla = Localizations.localeOf(context).languageCode == 'bn';
    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final category = isBangla
        ? switch (notice.category) {
            'classes' => 'ক্লাস',
            'exams' => 'পরীক্ষা',
            'general' => 'সাধারণ',
            _ => notice.category,
          }
        : notice.category[0].toUpperCase() + notice.category.substring(1);

    return Material(
      color: context.colors.cardColor,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            border: Border.all(color: context.colors.cardBorderColor),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42.w,
                    height: 42.w,
                    decoration: BoxDecoration(
                      color: AppColors.noticePrimary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      notice.icon,
                      size: 22.sp,
                      color: AppColors.noticePrimary,
                    ),
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: isExpanded ? null : 2,
                          overflow: isExpanded ? null : TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isUnread
                                ? context.colors.textPrimaryColor
                                : context.colors.textSecondaryColor,
                            fontSize: 16.sp,
                            height: 1.2,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Gap(3.h),
                        Text(
                          '${notice.publishedAt} \u00B7 $category',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: context.colors.textSecondaryColor,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isUnread) ...[
                    Gap(8.w),
                    Text(
                      'New',
                      style: TextStyle(
                        color: AppColors.noticePrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
              if (isExpanded) ...[
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Divider(
                    height: 1,
                    color: context.colors.cardBorderColor,
                  ),
                ),
                Text(
                  body,
                  style: TextStyle(
                    color: context.colors.textPrimaryColor,
                    fontSize: 14.sp,
                    height: 1.45,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
