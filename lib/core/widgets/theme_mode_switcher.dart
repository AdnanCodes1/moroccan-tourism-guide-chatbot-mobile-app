import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/theme_mode_controller.dart';

class ThemeModeSwitcher extends ConsumerWidget {
  const ThemeModeSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeControllerProvider);
    return Semantics(
      label: strings.themeMode,
      child: DropdownButton<ThemeMode>(
        value: themeMode,
        underline: const SizedBox.shrink(),
        items: [
          DropdownMenuItem(
            value: ThemeMode.system,
            child: Text(strings.themeSystem),
          ),
          DropdownMenuItem(
            value: ThemeMode.light,
            child: Text(strings.themeLight),
          ),
          DropdownMenuItem(
            value: ThemeMode.dark,
            child: Text(strings.themeDark),
          ),
        ],
        onChanged: (value) {
          if (value != null) {
            ref.read(themeModeControllerProvider.notifier).setThemeMode(value);
          }
        },
      ),
    );
  }
}
