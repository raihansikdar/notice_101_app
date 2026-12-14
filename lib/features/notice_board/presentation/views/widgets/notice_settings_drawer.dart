import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/core/component/language_button/language_button_component.dart';
import 'package:notice_101_app/core/component/sky_theme_toggle_switch/sky_theme_toggle_switch.dart';
import 'package:notice_101_app/core/utility/common_riverpod/theme/theme_notifier.dart';

class NoticeSettingsDrawer extends ConsumerWidget {
  const NoticeSettingsDrawer({
    required this.isEmptyStatePreview,
    required this.onEmptyStatePreviewChanged,
    super.key,
  });

  final bool isEmptyStatePreview;
  final ValueChanged<bool> onEmptyStatePreviewChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    return Drawer(
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomContainerComponent(
              backgroundColor: AppColors.noticePrimary,
              padding: EdgeInsets.fromLTRB(
                20.w,
                MediaQuery.of(context).padding.top + 26.h,
                20.w,
                22.h,
              ),
              child: Row(
                children: [
                  const Icon(Icons.tune_rounded, color: Colors.white, size: 28),
                  Gap(12.w),
                  CustomText(
                    text: 'settings.title'.tr(),
                    maxLines: 1,
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(
                isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                color: AppColors.noticePrimary,
              ),
              title: CustomText(text: 'settings.theme'.tr(), maxLines: 1),
              subtitle: CustomText(
                text: isDark ? 'settings.dark'.tr() : 'settings.light'.tr(),
                maxLines: 1,
              ),
              trailing: const SkyThemeToggleSwitch(),
            ),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 10.h),
              child: Row(
                children: [
                  Icon(Icons.language_rounded, color: AppColors.noticePrimary),
                  Gap(12.w),
                  CustomText(
                    text: 'settings.language'.tr(),
                    maxLines: 1,
                    color: context.colors.textPrimaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const LanguageButton(),
            ),
            Gap(18.h),
            const Divider(height: 1),
            SwitchListTile(
              secondary: Icon(
                Icons.inbox_outlined,
                color: AppColors.noticePrimary,
              ),
              title: CustomText(
                text: 'settings.empty_state_preview'.tr(),
                maxLines: 2,
              ),
              subtitle: CustomText(
                text: isEmptyStatePreview
                    ? 'settings.empty_state_preview_on'.tr()
                    : 'settings.empty_state_preview_off'.tr(),
                maxLines: 3,
                color: context.colors.textSecondaryColor,
              ),
              value: isEmptyStatePreview,
              activeThumbColor: AppColors.noticePrimary,
              onChanged: (enabled) {
                Navigator.of(context).pop();
                onEmptyStatePreviewChanged(enabled);
              },
            ),
          ],
        ),
      ),
    );
  }
}
