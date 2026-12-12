import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/locale_controller.dart';
import '../l10n/generated/app_localizations.dart';

class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeControllerProvider);
    return Semantics(
      label: AppLocalizations.of(context)!.language,
      child: DropdownButton<Locale>(
        value: locale,
        underline: const SizedBox.shrink(),
        items: const [
          DropdownMenuItem(value: Locale('en'), child: Text('English')),
          DropdownMenuItem(value: Locale('fr'), child: Text('Français')),
          DropdownMenuItem(value: Locale('ar'), child: Text('العربية')),
        ],
        onChanged: (value) {
          if (value != null) {
            ref.read(localeControllerProvider.notifier).setLocale(value);
          }
        },
      ),
    );
  }
}
