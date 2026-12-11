import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:notice_101_app/application/application.dart';
import 'package:notice_101_app/core/core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  // await LocalStorage.getThemeMode();
  // await LocalStorage.getLangCode();
  // await LocalStorage.getFontSizeIndex();
  // await LocalStorage.getTtsVoiceName();
  // await LocalStorage.getFlutterTtsVoiceName();
  // await LocalStorage.getTtsEngine();
  // await LocalStorage.getHomeShowCase();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,

      systemNavigationBarColor: Color(0xFF0D1210),
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Color(0xFF0D1210),

      systemNavigationBarContrastEnforced: false,
    ),

  );

  runApp(
    ProviderScope(child: const Notice101App()
    ),
  );
}
