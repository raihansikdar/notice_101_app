// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:notice_101_app/core/component/custom_container/custom_container_component.dart';
// import 'package:notice_101_app/core/component/custom_text/custom_text.dart';
// import 'package:notice_101_app/core/helper/extension/theme_extension.dart';
// import 'package:notice_101_app/core/utility/common_riverpod/language/language_provider.dart';
// import 'package:notice_101_app/core/utility/style/colors/app_colors.dart';
//
// class LanguageButton extends ConsumerWidget {
//   const LanguageButton({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentLocale = ref.watch(languageProvider);
//     final isEnglish = currentLocale.languageCode == 'en';
//
//     return CustomContainerComponent(
//       width: 76.w,
//       height: 24.h,
//       padding: EdgeInsets.zero,
//       // padding: EdgeInsets.all(3.r),
//       backgroundColor: context.colors.cardColor,
//       borderRadius: BorderRadius.circular(20.r),
//       border: Border.all(
//         color: context.colors.cardBorderColor,
//         width: 1.w,
//       ),
//       child: Row(
//         children: [
//           // English Option
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 if (!isEnglish) {
//                   ref.read(languageProvider.notifier).changeLanguage('en');
//                 }
//               },
//               child: Card(
//                 elevation: 1,
//                 color: context.colors.cardColor,
//                 margin: EdgeInsets.all(3.w).copyWith(right: 0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.only(topRight: Radius.zero,bottomRight: Radius.zero,topLeft: Radius.circular(16.r),bottomLeft: Radius.circular(16.r)),
//                 ),
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 200),
//                   curve: Curves.easeInOut,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                     color: isEnglish
//                         ? context.colors.primaryColor
//                         : Colors.transparent,
//                     borderRadius: BorderRadius.only(topRight: Radius.zero,bottomRight: Radius.zero,topLeft: Radius.circular(16.r),bottomLeft: Radius.circular(16.r)),
//                   ),
//                   child: CustomText(
//                     text: "En",
//                     fontSize: 12.sp,
//                     fontWeight: isEnglish ? FontWeight.w700 : FontWeight.w500,
//                     color: isEnglish
//                         ? AppColors.whiteColor
//                         : context.colors.textSecondaryColor,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           // Bangla Option
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 if (isEnglish) {
//                   ref.read(languageProvider.notifier).changeLanguage('bn');
//                 }
//               },
//               child: Card(
//                 elevation: 1,
//                 color: context.colors.cardColor,
//                 margin: EdgeInsets.all(3.w).copyWith(left: 0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.only(topRight: Radius.circular(16.r),bottomRight:  Radius.circular(16.r),topLeft: Radius.zero,bottomLeft: Radius.zero),
//                 ),
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 200),
//                   curve: Curves.easeInOut,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                     color: !isEnglish
//                         ? context.colors.primaryColor
//                         : Colors.transparent,
//                     borderRadius: BorderRadius.only(topRight: Radius.circular(16.r),bottomRight:  Radius.circular(16.r),topLeft: Radius.zero,bottomLeft: Radius.zero),
//                   ),
//                   child: CustomText(
//                     text: "বাং", //"বাংলা"
//                     fontSize: 12.sp,
//                     fontWeight: !isEnglish ? FontWeight.w700 : FontWeight.w500,
//                     color: !isEnglish
//                         ? AppColors.whiteColor
//                         : context.colors.textSecondaryColor,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
