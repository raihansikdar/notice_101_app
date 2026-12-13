import 'package:flutter/material.dart';
import 'package:notice_101_app/core/constant/app_constant.dart';
import 'package:notice_101_app/core/helper/app_logs/app_logs.dart';
import 'package:notice_101_app/core/local_storage/storage_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Locale? _appLocal;
  static Locale? get appLocal => _appLocal;

  static ThemeMode? _themeMode;
  static ThemeMode? get themeMode => _themeMode;

  // >----------------->> Language <<------------------<
  static Future<void> setLangCode({required Locale currentLang}) async {
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(
      StorageConstant.langCode,
      currentLang.languageCode,
    );
    _appLocal = currentLang;
    AppLogs.kLog("====> Set Lang: $_appLocal");
  }

  static Future<void> getLangCode() async {
    final sharePreferences = await SharedPreferences.getInstance();

    final languageCode =
        sharePreferences.getString(StorageConstant.langCode) ??
        AppConstant.defaultLanguage;
    _appLocal = Locale(languageCode);
    AppLogs.kLog("====> Get Lang: $_appLocal");
  }

  // >----------------->> Theme <<------------------<

  static Future<void> setThemeMode({required ThemeMode themeMode}) async {
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(
      StorageConstant.themeMode,
      themeMode == ThemeMode.light ? 'light' : 'dark',
    );

    _themeMode = themeMode;
    AppLogs.kLog("====> Set themeMode: $_themeMode");
  }

  static Future<void> getThemeMode() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    final saveThemeMode =
        sharedPreferences.getString(StorageConstant.themeMode) ?? 'light';
    _themeMode = saveThemeMode == 'light' ? ThemeMode.light : ThemeMode.dark;

    AppLogs.kLog("====> Get themeMode: $_themeMode");
  }
}
