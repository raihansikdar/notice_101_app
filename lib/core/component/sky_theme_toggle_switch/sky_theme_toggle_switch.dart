import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/core/utility/common_riverpod/theme/theme_provider.dart';

class SkyThemeToggleSwitch extends ConsumerWidget {
  const SkyThemeToggleSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return Switch.adaptive(
      value: themeMode == ThemeMode.dark,
      onChanged: (_) => ref.read(themeProvider.notifier).changeTheme(),
      activeThumbColor: AppColors.noticePrimary,
    );
  }
}
