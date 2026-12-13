import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notice_101_app/core/component/custom_text/custom_text.dart';
import 'package:notice_101_app/core/helper/extension/theme_extension.dart';

class AdsBottomCardComponent extends StatelessWidget {
  final VoidCallback? onClose;
  final List<BoxShadow>? boxShadow;

  const AdsBottomCardComponent({super.key, this.onClose, this.boxShadow});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // ক্লোজ বাটন - এডের কার্ডের ঠিক উপরে ডানপাশে লাগানো
          InkWell(
            onTap: onClose ?? () => Navigator.maybePop(context),
            child: Container(
              height: 28.w,
              width: 32.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.cardColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(8.r)),
                boxShadow: [
                  BoxShadow(
                    color: context.colors.shadowColor,
                    blurRadius: 4,
                    offset: const Offset(-1, -1),
                  ),
                ],
              ),
              child: Icon(
                Icons.close,
                size: 18.sp,
                color: context.colors.inverseColor,
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              color: context.colors.cardColor,
              // border: Border(
              //   top: BorderSide(
              //     color: context.colors.cardBorderColor,
              //     width: 1,
              //   ),
              // ),
              boxShadow:
                  boxShadow ??
                  [
                    BoxShadow(
                      color: context.colors.shadowColor,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
            ),
            alignment: Alignment.center,
            child: CustomText(
              text: "Here will be ads",
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
              color: context.colors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

/*

class AdsBottomCardComponent extends StatelessWidget {
  final VoidCallback? onClose;
  final List<BoxShadow>? boxShadow;

  const AdsBottomCardComponent({
    super.key,
    this.onClose,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    final buttonHeight = 28.w;

    return SizedBox(
      width: double.infinity,
      // বাটন + এড কার্ড উভয়ের উচ্চতা
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          // ১. মূল এড কন্টেইনার (উপরে বাটনের সমান মার্জিন দেওয়া হয়েছে যাতে বাটনটি এর উপরে বসতে পারে)
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: buttonHeight),
            padding: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              color: context.colors.cardColor,
              boxShadow: boxShadow ?? [
                BoxShadow(
                  color: context.colors.shadowColor,
                  blurRadius: 5,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: CustomText(
              text: "Here will be ads",
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
              color: context.colors.primaryColor,
            ),
          ),

          // ২. ক্লোজ বাটন - Stack এর বাউন্ডারির ভেতরেই উপরে ডানপাশে
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onClose ?? () => Navigator.maybePop(context),
              child: Container(
                height: buttonHeight,
                width: 32.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.colors.cardColor,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(8.r)),
                  boxShadow: [
                    BoxShadow(
                      color: context.colors.shadowColor,
                      blurRadius: 4,
                      offset: const Offset(-1, -1),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.close,
                  size: 18.sp,
                  color: context.colors.inverseColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

*/
