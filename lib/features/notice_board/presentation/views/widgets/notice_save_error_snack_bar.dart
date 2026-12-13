import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';

class NoticeSaveErrorSnackBar extends SnackBar {
  NoticeSaveErrorSnackBar({required VoidCallback onRetry, super.key})
    : super(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.noticeSnackBarBackground,
        elevation: 0,
        margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        content: CustomText(
          text: 'notice_board.error.save'.tr(),
          maxLines: 1,
          color: AppColors.whiteColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        action: SnackBarAction(
          label: 'notice_board.error.retry'.tr().toUpperCase(),
          textColor: AppColors.noticeSnackBarAction,
          onPressed: onRetry,
        ),
      );
}
