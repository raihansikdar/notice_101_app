import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/component/custom_button/custom_button_component.dart';
import 'package:notice_101_app/core/core.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomContainerComponent(
              width: 104.w,
              height: 104.w,
              backgroundColor: AppColors.noticeError.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999.r),
              alignment: Alignment.center,
              child: Icon(
                Icons.warning_amber_rounded,
                size: 40.sp,
                color: AppColors.noticeError,
              ),
            ),
            Gap(14.h),
            CustomText(
              text: 'notice_board.error.load_title'.tr(),
              maxLines: 2,
              textAlign: TextAlign.center,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
            Gap(6.h),
            CustomText(
              text: 'notice_board.error.connection'.tr(),
              maxLines: 2,
              textAlign: TextAlign.center,
              color: context.colors.textSecondaryColor,
              fontSize: 16.sp,
              height: 1.35,
            ),
            Gap(12.h),
            CustomButtonComponent(
              text: 'notice_board.error.retry'.tr(),
              onTap: onRetry,
              backgroundColor: AppColors.noticePrimary,
              width: 104.w,
              height: 42.h,
              borderRadius: 24.r,
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
            ),
          ],
        ),
      ),
    );
  }
}
