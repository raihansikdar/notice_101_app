import 'package:material_ui/material_ui.dart';
import 'package:notice_101_app/core/constant/app_constant.dart';
import 'package:notice_101_app/core/helper/app_logs/app_logs.dart';
import 'package:notice_101_app/core/local_storage/storage_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Locale? _appLocal;
  static Locale? get appLocal => _appLocal;

  static String? _ttsVoiceName;
  static String? get ttsVoiceName => _ttsVoiceName;

  static String? _flutterTtsVoiceName;
  static String? get flutterTtsVoiceName => _flutterTtsVoiceName;

  static final ValueNotifier<String> ttsEngineNotifier = ValueNotifier('flutter');
  //


  // >----------------->> Language <<------------------<
  static Future<void>setLangCode({required Locale currentLang}) async{
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(StorageConstant.langCode, currentLang.languageCode);
    _appLocal = currentLang;
    AppLogs.kLog("====> Set Lang: $_appLocal");

  }

  static Future<void> getLangCode()async{
    final sharePreferences = await SharedPreferences.getInstance();

    final languageCode = sharePreferences.getString(StorageConstant.langCode) ?? AppConstant.defaultLanguage;
    _appLocal = Locale(languageCode);
    AppLogs.kLog("====> Get Lang: $_appLocal");
  }

  // >----------------->> Theme <<------------------<

  static ThemeMode? _themeMode;
  static ThemeMode? get themeMode => _themeMode;

  static Future<void> setThemeMode({required ThemeMode themeMode}) async{
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(StorageConstant.themeMode,  themeMode == ThemeMode.light ? 'light' : 'dark');

    _themeMode = themeMode;
    AppLogs.kLog("====> Set themeMode: $_themeMode");
  }

  static Future<void> getThemeMode() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    final saveThemeMode = sharedPreferences.getString(StorageConstant.themeMode) ?? 'light';
    _themeMode = saveThemeMode == 'light' ? ThemeMode.light : ThemeMode.dark;

    AppLogs.kLog("====> Get themeMode: $_themeMode");
  }

  // >----------------->> Font size <<------------------<

  static int? _fontSizeIndex;
  static int? get fontSizeIndex => _fontSizeIndex;

  static Future<void> setFontSizeIndex({required int index}) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setInt(StorageConstant.fontSizeIndex, index);
    _fontSizeIndex = index;
  }

  static Future<void> getFontSizeIndex() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    _fontSizeIndex = sharedPreferences.getInt(StorageConstant.fontSizeIndex) ?? 1;
  }

  // >----------------->> show case <<------------------<

   static bool? _homeShowCase;
   static bool? get homeShowCase => _homeShowCase;

   static Future<void>setHomeShowCase({required bool homeShowCase}) async{
     final sharedPreferences = await SharedPreferences.getInstance();

     await sharedPreferences.setBool(StorageConstant.homeShowCaseElement, homeShowCase);
     _homeShowCase = homeShowCase;

     AppLogs.kLog("====> Set homeShowCase: $_homeShowCase");
   }

  static Future<void> getHomeShowCase() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    final saveHomeCase = sharedPreferences.getBool(StorageConstant.homeShowCaseElement);
      _homeShowCase = saveHomeCase ?? false;

    AppLogs.kLog("====> Get homeShowCase: $_homeShowCase");
  }
// -------------- pdf Part --------------
  static bool? _pdfShowCase;
  static bool? get pdfShowCase => _pdfShowCase;

  static Future<void> setPdfShowCase({required bool pdfShowCase}) async {
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setBool(StorageConstant.pdfShowCaseElement, pdfShowCase);
    _pdfShowCase = pdfShowCase;

    AppLogs.kLog("====> Set pdfShowCase: $_pdfShowCase");
  }

  static Future<void> getPdfShowCase() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    final savePdfCase = sharedPreferences.getBool(StorageConstant.pdfShowCaseElement);
    _pdfShowCase = savePdfCase ?? false;

    AppLogs.kLog("====> Get pdfShowCase: $_pdfShowCase");
  }

  // -------------- Text-to-speech voice --------------
  static Future<void> setTtsVoiceName({required String voiceName}) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(StorageConstant.ttsVoiceName, voiceName);
    _ttsVoiceName = voiceName;
  }

  static Future<void> getTtsVoiceName() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    _ttsVoiceName = sharedPreferences.getString(StorageConstant.ttsVoiceName);
  }

  static Future<void> setFlutterTtsVoiceName({required String voiceName}) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(
      StorageConstant.flutterTtsVoiceName,
      voiceName,
    );
    _flutterTtsVoiceName = voiceName;
  }

  static Future<void> getFlutterTtsVoiceName() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    _flutterTtsVoiceName = sharedPreferences.getString(
      StorageConstant.flutterTtsVoiceName,
    );
  }

  static Future<void> setTtsEngine({required String engine}) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(StorageConstant.ttsEngine, engine);
    ttsEngineNotifier.value = engine;
  }

  static Future<void> getTtsEngine() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    ttsEngineNotifier.value =
        sharedPreferences.getString(StorageConstant.ttsEngine) ?? 'flutter';
  }

}
