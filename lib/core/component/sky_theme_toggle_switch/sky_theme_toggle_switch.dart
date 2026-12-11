// import 'package:animated_theme_switcher/animated_theme_switcher.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';
// import 'package:notice_101_app/core/utility/common_riverpod/theme/theme_provider.dart';
// import 'package:notice_101_app/core/utility/style/theme/app_theme.dart';
//
// class SkyThemeToggleSwitch extends ConsumerWidget {
//   const SkyThemeToggleSwitch({
//     super.key,
//     this.width,
//     this.height,
//     this.animationDuration = const Duration(milliseconds: 1700),
//   });
//
//   final double? width;
//   final double? height;
//   final Duration animationDuration;
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return ThemeSwitcher.withTheme(
//       builder: (context, switcher, theme) {
//         final isDark = theme.brightness == Brightness.dark;
//
//         return GestureDetector(
//           onTap: () {
//             final newTheme = isDark ? AppTheme.lightTheme : AppTheme.darkTheme;
//             switcher.changeTheme(theme: newTheme);
//             final notifier = ref.read(themeProvider.notifier);
//             Future.delayed(animationDuration, () {
//               notifier.changeTheme();
//             });
//           },
//           child: Container(
//             width: width ?? 54.w,
//             height: height ?? 25.h,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(30.r),
//               gradient: LinearGradient(
//                 colors: isDark
//                     ? const [
//                         Color(0xFF0F172A),
//                         Color(0xFF1E1B4B),
//                         Color(0xFF312E81),
//                       ]
//                     : const [
//                         Color(0xFFE0F2FE),
//                         Color(0xFFBAE6FD),
//                       ],
//                 begin: Alignment.centerLeft,
//                 end: Alignment.centerRight,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
//                   blurRadius: 3,
//                   offset: const Offset(0, 1),
//                 ),
//               ],
//               border: Border.all(
//                 color: isDark
//                     ? Colors.white.withValues(alpha: 0.15)
//                     : const Color(0xFF38BDF8).withValues(alpha: 0.35),
//                 width: 1,
//               ),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(30.r),
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   // Background Stars (Dark mode)
//                   Positioned(
//                     left: 8.w,
//                     child: AnimatedOpacity(
//                       duration: const Duration(milliseconds: 300),
//                       opacity: isDark ? 1.0 : 0.0,
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(
//                             Icons.auto_awesome,
//                             size: 10.sp,
//                             color: const Color(0xFFFDE047).withValues(alpha: 0.8),
//                           ),
//                           Gap(2.w),
//                           Container(
//                             width: 2.5.w,
//                             height: 2.5.w,
//                             decoration: const BoxDecoration(
//                               color: Colors.white70,
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   // Background Clouds (Light mode)
//                   Positioned(
//                     right: 7.w,
//                     child: AnimatedOpacity(
//                       duration: const Duration(milliseconds: 300),
//                       opacity: isDark ? 0.0 : 1.0,
//                       child: Icon(
//                         Icons.cloud_rounded,
//                         size: 13.sp,
//                         color: const Color(0xFF0284C7).withValues(alpha: 0.7),
//                       ),
//                     ),
//                   ),
//
//                   // Sliding Sun / Moon Disc
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 3.w),
//                     child: AnimatedAlign(
//                       duration: const Duration(milliseconds: 350),
//                       curve: Curves.easeInOutBack,
//                       alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
//                       child: Container(
//                         width: 23.w,
//                         height: 23.w,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           gradient: RadialGradient(
//                             colors: isDark
//                                 ? const [
//                                     Color(0xFFFFFBEB),
//                                     Color(0xFFFEF08A),
//                                     Color(0xFFFACC15),
//                                   ]
//                                 : const [
//                                     Color(0xFFFFFBEB),
//                                     Color(0xFFFDE047),
//                                     Color(0xFFF59E0B),
//                                   ],
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha: 0.15),
//                               blurRadius: 3,
//                               offset: const Offset(0, 1),
//                             ),
//                           ],
//                         ),
//                         child: Center(
//                           child: AnimatedSwitcher(
//                             duration: const Duration(milliseconds: 250),
//                             transitionBuilder: (child, anim) => RotationTransition(
//                               turns: anim,
//                               child: ScaleTransition(scale: anim, child: child),
//                             ),
//                             child: isDark
//                                 ? Icon(
//                                     Icons.nightlight_round,
//                                     key: const ValueKey('moon'),
//                                     size: 13.sp,
//                                     color: const Color(0xFF1E1B4B),
//                                   )
//                                 : Icon(
//                                     Icons.wb_sunny_rounded,
//                                     key: const ValueKey('sun'),
//                                     size: 13.sp,
//                                     color: const Color(0xFFB45309),
//                                   ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
