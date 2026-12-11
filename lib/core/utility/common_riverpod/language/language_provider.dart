import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:notice_101_app/core/utility/common_riverpod/language/language_notifier.dart';

final languageProvider = StateNotifierProvider<LanguageNotifier,Locale>((ref){
  return LanguageNotifier();
});