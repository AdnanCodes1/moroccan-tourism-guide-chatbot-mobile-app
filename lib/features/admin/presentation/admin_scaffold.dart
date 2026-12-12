import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';

class AdminScaffold extends StatelessWidget {
  const AdminScaffold({
    required this.title,
    required this.selectedRoute,
    required this.body,
    this.actions = const [],
    this.floatingActionButton,
    super.key,
  });

  final String title;
  final String selectedRoute;
  final Widget body;
  final List<Widget> actions;
  final Widget? floatingActionButton;

  static const _routes = [
    ('/admin/dashboard', 'dashboard'),
    ('/admin/users', 'users'),
    ('/admin/conversations', 'conversations'),
    ('/admin/feedback', 'feedback'),
    ('/admin/analytics', 'analytics'),
    ('/admin/settings', 'settings'),
    ('/admin/documents', 'documents'),
    ('/admin/ingestion', 'ingestion'),
  ];

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final labels = {
      'dashboard': strings.adminDashboard,
      'users': strings.adminUsers,
      'conversations': strings.adminConversations,
      'feedback': strings.adminFeedback,
      'analytics': strings.adminAnalytics,
      'settings': strings.adminSettings,
      'documents': strings.adminDocuments,
      'ingestion': strings.adminIngestion,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          ...actions,
          IconButton(
            tooltip: strings.profileTitle,
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person_outline),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 12),
                child: Text(
                  strings.adminTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              for (final (route, key) in _routes)
                ListTile(
                  selected: selectedRoute == route,
                  leading: Icon(_iconFor(key)),
                  title: Text(labels[key]!),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.go(route);
                  },
                ),
            ],
          ),
        ),
      ),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }

  IconData _iconFor(String key) => switch (key) {
    'dashboard' => Icons.dashboard_outlined,
    'users' => Icons.people_outline,
    'conversations' => Icons.forum_outlined,
    'feedback' => Icons.rate_review_outlined,
    'analytics' => Icons.analytics_outlined,
    'settings' => Icons.settings_outlined,
    'documents' => Icons.description_outlined,
    _ => Icons.upload_file_outlined,
  };
}
