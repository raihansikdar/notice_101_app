import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_101_app/core/local_storage/local_storage.dart';

part 'theme_notifier.g.dart';

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {
  @override
  ThemeMode build() {
    _loadThemeMode();
    return LocalStorage.themeMode ?? ThemeMode.light;
  }

  Future<void> changeTheme() async {
    final newMode =
        state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;

    state = newMode;
    await LocalStorage.setThemeMode(themeMode: newMode);
  }

  Future<void> _loadThemeMode() async {
    await LocalStorage.getThemeMode();
    state = LocalStorage.themeMode ?? ThemeMode.light;
  }
}