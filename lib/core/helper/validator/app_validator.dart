// import 'package:flutter/material.dart';
// import 'package:notice_101_app/core/helper/extension/language_extension.dart';
//
// class AppValidators {
//   AppValidators._();
//
//   // Name: Bangla + English
//   static String? name(BuildContext context, String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return context.loc.validator_enter_name;
//     }
//
//     final regex = RegExp(
//       r"^[a-zA-Z\u0980-\u09FF]+(?:[ .'-][a-zA-Z\u0980-\u09FF]+)*$",
//     );
//
//     if (!regex.hasMatch(value.trim())) {
//       return context.loc.validator_valid_name;
//     }
//
//     return null;
//   }
//
//   // Email
//   static String? email(BuildContext context, String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return context.loc.validator_enter_email;
//     }
//
//     final regex = RegExp(
//       r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
//     );
//
//     if (!regex.hasMatch(value.trim())) {
//       return context.loc.validator_valid_email;
//     }
//
//     return null;
//   }
//
//   // Phone: Bangla + English (Exactly 11 digits)
//   static String? phone(BuildContext context, String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return context.loc.validator_enter_phone;
//     }
//
//     final normalized = _convertBanglaToEnglish(value.trim());
//
//     if (!RegExp(r'^\d{11}$').hasMatch(normalized)) {
//       return context.loc.validator_valid_phone_digits;
//     }
//
//     return null;
//   }
//
//   // Password: Required + Minimum 6 characters
//   static String? password(BuildContext context, String? value) {
//     if (value == null || value.isEmpty) {
//       return context.loc.validator_enter_password;
//     }
//
//     if (value.length < 6) {
//       return context.loc.validator_password_length;
//     }
//
//     return null;
//   }
//
//   // Bangla digits to English digits
//   static String _convertBanglaToEnglish(String value) {
//     return value.replaceAllMapped(
//       RegExp(r'[\u09E6-\u09EF]'),
//       (match) => String.fromCharCode(
//         match.group(0)!.codeUnitAt(0) - 0x09E6 + 0x30,
//       ),
//     );
//   }
// }
