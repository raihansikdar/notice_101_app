// import 'package:url_launcher/url_launcher.dart';
//
// class AppLauncher {
//   AppLauncher._();
//
//   static Future<void> email(String email) async {
//     final Uri uri = Uri(
//       scheme: 'mailto',
//       path: email,
//     );
//
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(
//         uri,
//         mode: LaunchMode.externalApplication,
//       );
//     }
//   }
//
//
//
//   static Future<void> call(String phone) async {
//     final Uri uri = Uri(
//       scheme: 'tel',
//       path: phone,
//     );
//
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(
//         uri,
//         mode: LaunchMode.externalApplication,
//       );
//     }
//   }
//
//
// }
