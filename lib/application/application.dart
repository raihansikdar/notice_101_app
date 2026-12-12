
import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/utility/style/theme/app_theme.dart';

import '../config/routes/app_routing.dart';
import '../core/utility/common_riverpod/theme/theme_provider.dart';
import 'package:notice_101_app/core/core.dart';


class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final currentTheme = themeMode == ThemeMode.dark
        ? AppTheme.darkTheme
        : AppTheme.lightTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final shortestSide = constraints.smallest.shortestSide;
        final isTablet = shortestSide >= 600;
        final isLandscape = constraints.maxWidth > constraints.maxHeight;

        final Size designSize;
        if (isTablet) {
          designSize = isLandscape ? const Size(900, 460) : const Size(768, 1024);
        } else {
          designSize = isLandscape ? const Size(750,480) : const Size(360, 690);
        }

        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return ThemeProvider(
              initTheme: currentTheme,
              duration: const Duration(milliseconds: 1700),
              builder: (context, theme) {
                return MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  routerConfig: AppRouting.router,
                  title: 'Notice 101',
                  locale: context.locale,
                  localizationsDelegates: context.localizationDelegates,
                  supportedLocales: context.supportedLocales,
                  theme: theme,
                );
              },
            );
          },
        );
      },
    );
  }
}
