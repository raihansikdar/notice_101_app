import 'package:flutter/material.dart';

extension NumberLocalizationExtension on num {
  /// Converts English digits (0-9) to Bengali digits (০-৯) if the locale is Bengali ('bn')
  String toLocalizedDigits(BuildContext context) {
    final str = toString();
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'bn') {
      const enDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
      const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
      var result = str;
      for (var i = 0; i < 10; i++) {
        result = result.replaceAll(enDigits[i], bnDigits[i]);
      }
      return result;
    }
    return str;
  }
}

extension StringNumberLocalizationExtension on String {
  /// Converts English digits in a string to Bengali digits if locale is 'bn'
  String toLocalizedDigits(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'bn') {
      const enDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
      const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
      var result = this;
      for (var i = 0; i < 10; i++) {
        result = result.replaceAll(enDigits[i], bnDigits[i]);
      }
      return result;
    }
    return this;
  }

  /// Converts Bengali digits back to English digits (useful for parsing inputs)
  String toEnglishDigits() {
    const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    const enDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    var result = this;
    for (var i = 0; i < 10; i++) {
      result = result.replaceAll(bnDigits[i], enDigits[i]);
    }
    return result;
  }
}
