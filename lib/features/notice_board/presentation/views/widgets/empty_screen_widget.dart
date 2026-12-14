import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/gen/assets.gen.dart';

class EmptyScreenWidget extends StatelessWidget {
  const EmptyScreenWidget({required this.isUnreadFilter, super.key});

  final bool isUnreadFilter;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: isUnreadFilter
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomContainerComponent(
                    width: 96.w,
                    height: 96.w,
                    backgroundColor: context.colors.emptyStateSurfaceColor,
                    borderRadius: BorderRadius.circular(999.r),
                    child: Padding(
                      padding: EdgeInsets.all(8.w),
                      child: Image.asset(Assets.icons.speckerIocn.path),
                    ),
                  ),
                  Gap(12.h),
                  CustomText(
                    text: 'notice_board.empty.caught_up'.tr(),
                    maxLines: 2,
                    color: context.colors.textSecondaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomContainerComponent(
                  width: 96.w,
                  height: 96.w,
                  backgroundColor: context.colors.emptyStateSurfaceColor,
                  borderRadius: BorderRadius.circular(999.r),
                  child: Padding(
                    padding: EdgeInsets.all(8.w),
                    child: Image.asset(Assets.icons.speckerIocn.path),
                  ),
                ),
                Gap(12.h),
                CustomText(
                  text: 'notice_board.empty.no_notices_title'.tr(),
                  textAlign: TextAlign.center,
                  color: context.colors.textPrimaryColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
                Gap(6.h),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 270.w),
                  child: CustomText(
                    text: 'notice_board.empty.no_notices_body'.tr(),
                    textAlign: TextAlign.center,
                    color: context.colors.textSecondaryColor,
                    fontSize: 16.sp,
                    height: 1.35,
                    maxLines: 4,
                  ),
                ),
              ],
            ),
    );
  }
}
