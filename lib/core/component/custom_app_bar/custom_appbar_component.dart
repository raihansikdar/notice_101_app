import 'package:flutter/services.dart';
import 'package:notice_101_app/core/core.dart';

class CustomAppbarComponent extends StatelessWidget implements PreferredSizeWidget{
  const new({
    super.key,
    required this.titleText,
    this.actions,
  });

  final String titleText;
  final List<Widget>? actions;


  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AppBar(
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        // লাইট মোডে স্ট্যাটাস বারের আইকন/টেক্সট হবে ডার্ক, ডার্ক মোডে হবে লাইট
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: titleText,
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
          CustomText(
            text: "context.loc.nctb_ai_pathshala",
            fontSize: 9.5.sp,
            fontWeight: FontWeight.w500,
            color: context.colors.textSecondaryColor,
          ),
        ],
      ),
      actions: actions,
    );
  }
}
