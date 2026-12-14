import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/core/utility/common_riverpod/language/language_notifier.dart';

class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLanguage = context.locale.languageCode;

    return SegmentedButton<String>(
      segments: [
        ButtonSegment(value: 'en', label: Text('settings.english'.tr())),
        ButtonSegment(value: 'bn', label: Text('settings.bangla'.tr())),
      ],
      selected: {currentLanguage},
      showSelectedIcon: false,
      onSelectionChanged: (selection) async {
        final languageCode = selection.first;
        if (languageCode == currentLanguage) return;

        await ref.read(languageProvider.notifier).changeLanguage(languageCode);
        if (!context.mounted) return;
        await context.setLocale(Locale(languageCode));
      },
    );
  }
}
