import 'package:app_settings/app_settings.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/utility/style/theme/app_theme.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/widgets/offline_screen.dart';

import '../config/routes/app_routing.dart';
import '../core/utility/common_riverpod/theme/theme_notifier.dart';

import 'package:notice_101_app/core/core.dart';

class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    return LayoutBuilder(
      builder: (context, constraints) {
        final shortestSide = constraints.smallest.shortestSide;
        final isTablet = shortestSide >= 600;
        final isLandscape = constraints.maxWidth > constraints.maxHeight;

        final Size designSize;
        if (isTablet) {
          designSize = isLandscape
              ? const Size(900, 460)
              : const Size(768, 1024);
        } else {
          designSize = isLandscape
              ? const Size(750, 480)
              : const Size(360, 690);
        }

        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouting.router,
              title: 'app_name'.tr(),
              locale: context.locale,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: themeMode,
              builder: (context, child) {
                final connectivityAsyncValue = ref.watch(connectivityProvider);

                return connectivityAsyncValue.when(
                  data: (connectivityResults) {
                    if (connectivityResults.contains(ConnectivityResult.none)) {
                      return Scaffold(
                        appBar: AppBar(
                          title: CustomText(
                            text: 'notice_board.title'.tr(),
                            maxLines: 1,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        body: OfflineScreen(
                          onRetry: () => AppSettings.openAppSettings(
                            type: AppSettingsType.wifi,
                          ),
                        ),
                      );
                    }
                    return child ?? const SizedBox.shrink();
                  },
                  loading: () => const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  ),
                  error: (error, stackTrace) => Scaffold(
                    appBar: AppBar(
                      title: CustomText(
                        text: 'notice_board.title'.tr(),
                        maxLines: 1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    body: OfflineScreen(
                      onRetry: () => AppSettings.openAppSettings(
                        type: AppSettingsType.wifi,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
