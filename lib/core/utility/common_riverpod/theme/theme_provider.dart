import 'package:flutter_riverpod/legacy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101_app/core/utility/common_riverpod/theme/theme_notifier.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier,ThemeMode>((ref){
  return ThemeNotifier();
});