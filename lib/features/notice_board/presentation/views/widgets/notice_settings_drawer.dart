import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/core/component/language_button/language_button_component.dart';
import 'package:notice_101_app/core/component/sky_theme_toggle_switch/sky_theme_toggle_switch.dart';
import 'package:notice_101_app/core/utility/common_riverpod/theme/theme_provider.dart';

class NoticeSettingsDrawer extends ConsumerWidget {
  const NoticeSettingsDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(20.w, 26.h, 20.w, 22.h),
              color: context.colors.primaryColor,
              child: Row(
                children: [
                  const Icon(Icons.tune_rounded, color: Colors.white, size: 28),
                  Gap(12.w),
                  Text(
                    'settings.title'.tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(
                isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                color: context.colors.primaryColor,
              ),
              title: Text('settings.theme'.tr()),
              subtitle: Text(
                isDark ? 'settings.dark'.tr() : 'settings.light'.tr(),
              ),
              trailing: const SkyThemeToggleSwitch(),
            ),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 10.h),
              child: Row(
                children: [
                  Icon(
                    Icons.language_rounded,
                    color: context.colors.primaryColor,
                  ),
                  Gap(12.w),
                  Text(
                    'settings.language'.tr(),
                    style: TextStyle(
                      color: context.colors.textPrimaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const LanguageButton(),
            ),
          ],
        ),
      ),
    );
  }
}
