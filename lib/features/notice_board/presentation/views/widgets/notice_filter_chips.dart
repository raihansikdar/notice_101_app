import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';

class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    required this.selectedFilter,
    required this.onFilterSelected,
    required this.unreadCount,
    super.key,
  });

  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;
  final int unreadCount;

  static const filters = ['all', 'unread', 'exams', 'classes'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: 8.w,
          runSpacing: 4.h,
          children: filters.map((filter) {
            final selected = selectedFilter == filter;
            final labelColor = selected
                ? AppColors.whiteColor
                : context.colors.textSecondaryColor;
            final label = filter == 'unread'
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(
                        text: 'notice_board.filters.$filter'.tr(),
                        maxLines: 1,
                        color: labelColor,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      Gap(6.w),
                      CustomContainerComponent(
                        backgroundColor: selected
                            ? AppColors.whiteColor.withValues(alpha: 0.2)
                            : AppColors.noticePrimary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20.r),
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 2.h,
                        ),
                        child: CustomText(
                          text: '$unreadCount',
                          maxLines: 1,
                          color: selected
                              ? AppColors.whiteColor
                              : AppColors.noticePrimary,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : CustomText(
                    text: 'notice_board.filters.$filter'.tr(),
                    maxLines: 1,
                    color: labelColor,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                  );

            return ChoiceChip(
              label: label,
              selected: selected,
              onSelected: (_) => onFilterSelected(filter),
              showCheckmark: false,
              labelStyle: TextStyle(
                color: selected
                    ? AppColors.whiteColor
                    : context.colors.textSecondaryColor,
                fontWeight: FontWeight.w500,
                fontSize: 13.sp,
              ),
              selectedColor: AppColors.noticePrimary,
              backgroundColor: context.colors.cardColor,
              side: BorderSide(
                color: selected
                    ? AppColors.noticePrimary
                    : context.colors.buttonBorderColor,
              ),
              shape: const StadiumBorder(),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.symmetric(horizontal: 5.w),
            );
          }).toList(),
        ),
      ),
    );
  }
}
