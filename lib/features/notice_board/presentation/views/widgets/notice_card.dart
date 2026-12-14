import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:url_launcher/url_launcher.dart';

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
    this.attachmentUrl,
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
  final String? attachmentUrl;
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

  Future<void> _openAttachment() async {
    final attachmentUrl = notice.attachmentUrl;
    if (attachmentUrl == null) return;

    final uri = Uri.tryParse(attachmentUrl);
    if (uri == null || !uri.hasScheme) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final isBangla = Localizations.localeOf(context).languageCode == 'bn';
    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final category = 'notice_board.categories.${notice.category}'.tr();

    return Material(
      color: context.colors.cardColor,
      borderRadius: BorderRadius.circular(0.r),
      child: GestureDetector(
        onTap: onTap,
        // borderRadius: BorderRadius.circular(16.r),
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
                  CustomContainerComponent(
                    width: 42.w,
                    height: 42.w,
                    backgroundColor: AppColors.noticePrimary.withValues(
                      alpha: 0.14,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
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
                        CustomText(
                          text: title,
                          maxLines: isExpanded ? null : 2,
                          overflow: TextOverflow.ellipsis,
                          color: isUnread
                              ? context.colors.textPrimaryColor
                              : context.colors.textSecondaryColor,
                          fontSize: 15.sp,
                          height: 1.2,
                          fontWeight: isUnread
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                        Gap(3.h),
                        CustomText(
                          text: '${notice.publishedAt} \u00B7 $category',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          color: context.colors.textSecondaryColor,
                          fontSize: 13.sp,
                        ),
                      ],
                    ),
                  ),
                  if (isUnread) ...[
                    Gap(8.w),
                    CustomText(
                      text: 'notice_board.new_badge'.tr(),
                      maxLines: 1,
                      color: AppColors.noticePrimary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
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
                CustomText(
                  text: body,
                  maxLines: 50,
                  color: context.colors.textPrimaryColor,
                  fontSize: 14.sp,
                  height: 1.45,
                ),
                if (notice.attachmentUrl?.trim().isNotEmpty == true) ...[
                  Gap(10.h),
                  CustomContainerComponent(
                    onTap: _openAttachment,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 7.h,
                    ),
                    backgroundColor: context.colors.emptyStateSurfaceColor,
                    borderRadius: BorderRadius.circular(20.r),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.attach_file_rounded,
                          size: 16.sp,
                          color: AppColors.noticePrimary,
                        ),
                        Gap(4.w),
                        CustomText(
                          text: 'notice_board.attachment'.tr(),
                          maxLines: 1,
                          color: AppColors.noticePrimary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
