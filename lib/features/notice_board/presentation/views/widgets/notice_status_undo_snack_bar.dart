import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';

class NoticeStatusUndoSnackBar extends SnackBar {
  NoticeStatusUndoSnackBar({
    required String message,
    required VoidCallback onUndo,
    super.key,
  }) : super(
         behavior: SnackBarBehavior.floating,
         duration: const Duration(seconds: 4),
         persist: false,
         backgroundColor: AppColors.noticeSnackBarBackground,
         elevation: 0,
         margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(16.r),
         ),
         content: CustomText(
           text: message,
           maxLines: 1,
           color: AppColors.whiteColor,
           fontSize: 14.sp,
         ),
         action: SnackBarAction(
           label: 'notice_board.swipe.undo'.tr().toUpperCase(),
           textColor: AppColors.noticeSnackBarAction,
           onPressed: onUndo,
         ),
       );
}
