import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/widgets/app_error_view.dart';
import 'auth_screen_helpers.dart';
import 'session_controller.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sessionControllerProvider.notifier).restore();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (session.isLoading) ...[
                const CircularProgressIndicator(),
                const SizedBox(height: 20),
                Text(strings.restoreSession),
              ] else if (session.failure != null) ...[
                AppErrorView(
                  message: localizedFailure(strings, session.failure!),
                  retryLabel: strings.retry,
                  onRetry: () =>
                      ref.read(sessionControllerProvider.notifier).restore(),
                ),
                TextButton(
                  onPressed: () => context.go('/login'),
                  child: Text(strings.continueToLogin),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
