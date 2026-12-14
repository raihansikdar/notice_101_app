import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_101_app/core/constant/app_constant.dart';
import 'package:notice_101_app/core/local_storage/local_storage.dart';

part 'language_notifier.g.dart';

@Riverpod(keepAlive: true)
class LanguageNotifier extends _$LanguageNotifier {
  @override
  Locale build() {
    _loadSavedLanguage();
    return Locale(AppConstant.defaultLanguage);
  }

  Future<void> changeLanguage(String langCode) async {
    if (state.languageCode == langCode) return;

    final locale = Locale(langCode);
    state = locale;
    await LocalStorage.setLangCode(currentLang: locale);
  }

  Future<void> _loadSavedLanguage() async {
    await LocalStorage.getLangCode();
    state = LocalStorage.appLocal ?? Locale(AppConstant.defaultLanguage);
  }
}