//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:animated_theme_switcher/animated_theme_switcher.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:notice_101_app/core/component/custom_container/custom_container_component.dart';
// import 'package:notice_101_app/core/helper/extension/theme_extension.dart';
// import 'package:notice_101_app/core/utility/common_riverpod/theme/theme_provider.dart';
// import 'package:notice_101_app/core/utility/style/theme/app_theme.dart';
//
// class CustomThemeSwitcherButton extends ConsumerWidget {
//   const CustomThemeSwitcherButton({
//     super.key,
//     this.size,
//     this.iconSize,
//     this.borderRadius,
//   });
//
//   final double? size;
//   final double? iconSize;
//   final double? borderRadius;
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return ThemeSwitcher.withTheme(
//       builder: (context, switcher, theme) {
//         final isDark = theme.brightness == Brightness.dark;
//
//         return CustomContainerComponent(
//           height: (size ?? 30).w,
//           width: (size ?? 30).w,
//           border: Border.all(
//             color: context.colors.cardBorderColor,
//           ),
//           borderRadius: BorderRadius.circular(
//             (borderRadius ?? 999).r,
//           ),
//           child: IconButton(
//             padding: EdgeInsets.zero,
//             onPressed: () {
//               final newTheme = isDark
//                   ? AppTheme.lightTheme
//                   : AppTheme.darkTheme;
//
//               switcher.changeTheme(theme: newTheme);
//
//               final notifier = ref.read(themeProvider.notifier);
//               Future.delayed(const Duration(milliseconds: 1700), () {
//                 notifier.changeTheme();
//               });
//             },
//             icon: Icon(
//               isDark
//                   ? Icons.light_mode_outlined
//                   : Icons.dark_mode_outlined,
//               size: iconSize?.r,
//               color: context.colors.textPrimaryColor,
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
