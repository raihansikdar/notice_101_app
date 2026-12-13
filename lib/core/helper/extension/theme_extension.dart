import 'package:flutter/material.dart';
import 'package:notice_101_app/core/utility/style/theme/app_theme_color.dart';

extension AppThemeContextExtension on BuildContext {
  AppThemeColors get colors => Theme.of(this).extension<AppThemeColors>()!;
}
