import 'package:notice_101_app/config/routes/app_routing.dart';
import 'package:notice_101_app/core/core.dart';


class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {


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
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                routerConfig: AppRouting.router,
                title: 'Amar Dash',
               // locale: context.locale,
                //supportedLocales: context.supportedLocales,
                //localizationsDelegates: context.localizationDelegates,
              //  theme: theme,

              );
            },
        );
      },
    );
  }
}
