import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/failures.dart';
import '../../../core/theme/theme_mode_controller.dart';
import '../../../core/widgets/app_error_view.dart';
import '../../../core/widgets/language_switcher.dart';
import '../../../core/widgets/theme_mode_switcher.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../../auth/presentation/session_controller.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _isLoggingOut = false;

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final strings = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.profileLogoutConfirmTitle),
        content: Text(strings.profileLogoutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(strings.logout),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    setState(() => _isLoggingOut = true);
    try {
      await ref.read(sessionControllerProvider.notifier).logout();
    } on Object catch (error) {
      if (!context.mounted) return;
      final failure = FailureMapper.from(error);
      final message =
          failure.kind == FailureKind.network ||
              failure.kind == FailureKind.timeout
          ? strings.profileLogoutServerWarning
          : localizedFailure(strings, failure);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _isLoggingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final session = ref.watch(sessionControllerProvider);
    final user = session.user;
    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.profileTitle)),
        body: AppErrorView(
          message: localizedFailure(
            strings,
            session.failure ?? const AppFailure(FailureKind.unauthorized),
          ),
          retryLabel: strings.continueToLogin,
          onRetry: () => context.go('/login'),
        ),
      );
    }

    final themeMode = ref.watch(themeModeControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(strings.profileTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.all(24),
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Icon(
              Icons.person_outline,
              size: 36,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user.username,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          SelectableText(user.email, textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Text(
            strings.profileRoles,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final role in user.roles)
                Chip(
                  label: Text(
                    role == 'ROLE_ADMIN' ? strings.roleAdmin : strings.roleUser,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today_outlined),
            title: Text(
              strings.profileMemberSince(
                MaterialLocalizations.of(context)
                    .formatMediumDate(user.createdAt.toLocal()),
              ),
            ),
          ),
          const Divider(height: 32),
          Text(
            strings.language,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: LanguageSwitcher(),
          ),
          const SizedBox(height: 12),
          Text(
            strings.themeMode,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Semantics(
              value: switch (themeMode) {
                ThemeMode.system => strings.themeSystem,
                ThemeMode.light => strings.themeLight,
                ThemeMode.dark => strings.themeDark,
              },
              child: const ThemeModeSwitcher(),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _isLoggingOut ? null : () => _logout(context, ref),
            icon: const Icon(Icons.logout),
            label: _isLoggingOut
                ? const SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(strings.logout),
          ),
        ],
      ),
    );
  }
}
