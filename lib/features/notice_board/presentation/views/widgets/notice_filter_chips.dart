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
            final isDark = Theme.of(context).brightness == Brightness.dark;
            final labelColor = selected
                ? AppColors.whiteColor
                : context.colors.textSecondaryColor;
            final label = CustomText(
              text: 'notice_board.filters.$filter'.tr(),
              maxLines: 1,
              color: labelColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            );

            final chip = ChoiceChip(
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
              padding: EdgeInsets.only(
                left: 5.w,
                right: filter == 'unread' ? 15.w : 5.w,
              ),
            );

            if (filter != 'unread') return chip;

            return Stack(
              clipBehavior: Clip.none,
              children: [
                chip,
                Positioned(
                  top: -7.h,
                  right: 3.w,
                  child: CustomContainerComponent(
                    backgroundColor: selected
                        ? (isDark
                              ? AppColors.darkCardColor
                              : AppColors.whiteColor)
                        : (isDark
                              ? AppColors.darkEmptyStateSurfaceColor
                              : AppColors.lightEmptyStateSurfaceColor),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: context.colors.cardBorderColor),
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 1.h,
                    ),
                    child: CustomText(
                      text: '$unreadCount',
                      maxLines: 1,
                      color: context.colors.textPrimaryColor,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
