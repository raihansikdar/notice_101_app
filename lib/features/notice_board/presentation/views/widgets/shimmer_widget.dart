import 'package:notice_101_app/core/core.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? const Color(0xFF333942) : const Color(0xFFDDE2EB),
      highlightColor: isDark
          ? const Color(0xFF4A515D)
          : const Color(0xFFF2F4F8),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        itemCount: 6,
        separatorBuilder: (_, _) => Gap(16.h),
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomContainerComponent(
                width: 50.w,
                height: 50.w,
                backgroundColor: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(10.r),
              ),
              Gap(8.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 5.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomContainerComponent(
                        width: 175.w,
                        height: 9.h,
                        backgroundColor: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      Gap(6.h),
                      CustomContainerComponent(
                        width: 95.w,
                        height: 9.h,
                        backgroundColor: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
