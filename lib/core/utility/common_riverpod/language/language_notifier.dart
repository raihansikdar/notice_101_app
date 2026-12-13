import 'dart:ui';

import 'package:flutter_riverpod/legacy.dart';
import 'package:notice_101_app/core/constant/app_constant.dart';
import 'package:notice_101_app/core/local_storage/local_storage.dart';

class LanguageNotifier extends StateNotifier<Locale> {
  LanguageNotifier() : super(Locale(AppConstant.defaultLanguage)) {
    _loadSaveLang();
  }

  // void toggleLanguage()async{
  //   if (state.languageCode == 'en'){
  //     state = Locale('bn');
  //   }else{
  //     state = Locale('en');
  //   }
  //
  //   await LocalStorage.setLangCode(currentLang: state);
  // }

  Future<void> changeLanguage(String langCode) async {
    if (state.languageCode == langCode) return;
    state = Locale(langCode);
    await LocalStorage.setLangCode(currentLang: state);
  }

  Future<void> _loadSaveLang() async {
    await LocalStorage.getLangCode();
    state = LocalStorage.appLocal ?? Locale(AppConstant.defaultLanguage);
  }
}
