import 'package:flutter/widgets.dart';

class AppFormater {
  AppFormater._();

  // Counter Formatter
  static String counterFormater(int seconds, String languageCode) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    final time =
        '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';

    if (languageCode == 'bn') {
      return toBanglaDigits(time);
    }

    return time;
  }

  // English to Bangla Digits
  static String toBanglaDigits(String value) {
    const englishDigits = '0123456789';
    const banglaDigits = '০১২৩৪৫৬৭৮৯';

    return value.split('').map((char) {
      final index = englishDigits.indexOf(char);

      return index != -1 ? banglaDigits[index] : char;
    }).join();
  }

  // Localize digits by Context or Locale code
  static String localizeDigits(String value, BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    if (languageCode == 'bn') {
      return toBanglaDigits(value);
    }
    return value;
  }

  // Email Masking Formatter
  static String maskEmail(String email) {
    final parts = email.split('@');

    if (parts.length != 2 || parts[0].isEmpty || parts[1].isEmpty) {
      return email;
    }

    final username = parts[0];
    final domain = parts[1];

    if (username.length == 1) {
      return '$username@$domain';
    }

    if (username.length == 2) {
      return '${username[0]}•@$domain';
    }

    final firstChar = username[0];
    final lastChar = username[username.length - 1];

    final maskedPart = '*' * (username.length - 2);

    return '$firstChar$maskedPart$lastChar@$domain';
  }
}
