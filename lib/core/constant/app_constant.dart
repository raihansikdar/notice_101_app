import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppConstant {
  AppConstant._();

  static bool isTablet(BuildContext context) {
    return MediaQuery.sizeOf(context).width > 600;
  }

  static String defaultLanguage = 'bn';
  static String copyRight = 'স্বত্ব: ©️ আমার দেশ';
  static String editor = 'সম্পাদক: মাহমুদুর রহমান';

  static double homeTopMainNewsTitleSize = 20.sp;
  static double homeSubMainNewsTitleSize = 17.sp;
  static double homeDesTextSize = 14.sp;
  static double homeIconTextSize = 12.sp;
  static double homeIconSize = 14.sp;

  static const FontWeight homeTopMainNewsTitleWeight = FontWeight.w800;
  static const FontWeight homeSubMainNewsTitleWeight = FontWeight.w700;
  static const FontWeight homeDesTextWeight = FontWeight.w400;
  static const FontWeight homeIconTextWeight = FontWeight.w500;
}
