import 'package:notice_101_app/core/core.dart';

class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    required this.selectedFilter,
    required this.onFilterSelected,
    super.key,
  });

  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;

  static const filters = ['All', 'Unread', 'Exams', 'Classes'];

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

            return ChoiceChip(
              label: Text(filter),
              selected: selected,
              onSelected: (_) => onFilterSelected(filter),
              showCheckmark: false,
              labelStyle: TextStyle(
                color: selected
                    ? AppColors.whiteColor
                    : context.colors.textSecondaryColor,
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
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
