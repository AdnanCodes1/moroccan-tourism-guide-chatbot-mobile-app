import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/network/page_response.dart';
import '../../../core/network/failures.dart';
import '../../auth/presentation/auth_screen_helpers.dart';
import '../../auth/presentation/session_controller.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminUsersScreen extends ConsumerStatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  ConsumerState<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends ConsumerState<AdminUsersScreen> {
  final _queryController = TextEditingController();
  String? _role;
  bool? _enabled;
  int _page = 0;
  late Future<PageResponse<AdminUser>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<PageResponse<AdminUser>> _load({int page = 0}) {
    _page = page;
    return ref
        .read(adminRepositoryProvider)
        .users(
          query: _queryController.text,
          role: _role,
          enabled: _enabled,
          page: page,
        );
  }

  void _applyFilters() {
    setState(() {
      _future = _load();
    });
  }

  void _goToPage(int page) {
    setState(() {
      _future = _load(page: page);
    });
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final ownUserId = ref.watch(sessionControllerProvider).user?.id;
    return AdminScaffold(
      title: strings.adminUsers,
      selectedRoute: '/admin/users',
      body: FutureBuilder<PageResponse<AdminUser>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(
              context,
              snapshot.error!,
              () => _goToPage(_page),
            );
          }
          final response = snapshot.data!;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      child: TextField(
                        controller: _queryController,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _applyFilters(),
                        decoration: InputDecoration(
                          labelText: strings.adminSearch,
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 180,
                      child: DropdownButtonFormField<String?>(
                        initialValue: _role,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: strings.adminRole,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: null,
                            child: Text(strings.adminAll),
                          ),
                          DropdownMenuItem(
                            value: 'ROLE_USER',
                            child: Text(strings.roleUser),
                          ),
                          DropdownMenuItem(
                            value: 'ROLE_ADMIN',
                            child: Text(strings.roleAdmin),
                          ),
                        ],
                        onChanged: (value) => _role = value,
                      ),
                    ),
                    SizedBox(
                      width: 180,
                      child: DropdownButtonFormField<bool?>(
                        initialValue: _enabled,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: strings.adminEnabledFilter,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: null,
                            child: Text(strings.adminAll),
                          ),
                          DropdownMenuItem(
                            value: true,
                            child: Text(strings.adminEnabled),
                          ),
                          DropdownMenuItem(
                            value: false,
                            child: Text(strings.adminDisabled),
                          ),
                        ],
                        onChanged: (value) => _enabled = value,
                      ),
                    ),
                    FilledButton(
                      onPressed: _applyFilters,
                      child: Text(strings.adminApplyFilters),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: response.content.isEmpty
                    ? adminEmpty(
                        strings.adminNoUsers,
                        icon: Icons.people_outline,
                      )
                    : ListView.builder(
                        itemCount: response.content.length,
                        itemBuilder: (context, index) {
                          final user = response.content[index];
                          return Card(
                            margin: const EdgeInsetsDirectional.fromSTEB(
                              12,
                              4,
                              12,
                              8,
                            ),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.all(8),
                              child: Column(
                                children: [
                                  ListTile(
                                    title: Text(user.username),
                                    subtitle: Text(
                                      '${user.email}\n${user.roles.map((role) => role == 'ROLE_ADMIN' ? strings.roleAdmin : strings.roleUser).join(', ')}',
                                    ),
                                    isThreeLine: true,
                                    trailing: Text(
                                      user.enabled
                                          ? strings.adminEnabled
                                          : strings.adminDisabled,
                                    ),
                                    onTap: () => context.push(
                                      '/admin/users/${Uri.encodeComponent(user.id)}',
                                    ),
                                    minTileHeight: 56,
                                  ),
                                  AdminUserActions(
                                    user: user,
                                    isSelf: user.id == ownUserId,
                                    onUpdated: () => _goToPage(_page),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              AdminPageFooter(
                page: response.page,
                totalPages: response.totalPages,
                onPrevious: () => _goToPage(response.page - 1),
                onNext: () => _goToPage(response.page + 1),
              ),
            ],
          );
        },
      ),
    );
  }
}

class AdminUserActions extends ConsumerWidget {
  const AdminUserActions({
    required this.user,
    required this.isSelf,
    required this.onUpdated,
    super.key,
  });

  final AdminUser user;
  final bool isSelf;
  final VoidCallback onUpdated;

  Future<void> _setEnabled(BuildContext context, WidgetRef ref) async {
    final strings = AppLocalizations.of(context)!;
    final enabled = !user.enabled;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(
          enabled ? strings.adminConfirmEnable : strings.adminConfirmDisable,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(enabled ? strings.adminEnable : strings.adminDisable),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref.read(adminRepositoryProvider).setUserEnabled(user.id, enabled);
      if (context.mounted) onUpdated();
    } on Object catch (error) {
      if (!context.mounted) return;
      _showError(context, strings, error, () => _setEnabled(context, ref));
    }
  }

  Future<void> _changeRoles(BuildContext context, WidgetRef ref) async {
    final strings = AppLocalizations.of(context)!;
    final roles = user.roles.toSet();
    final selected = Set<String>.from(roles);
    final result = await showDialog<List<String>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(strings.adminChangeRoles),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(strings.adminConfirmRoles),
                CheckboxListTile(
                  value: selected.contains('ROLE_USER'),
                  title: Text(strings.roleUser),
                  onChanged: (value) => setDialogState(
                    () => value == true
                        ? selected.add('ROLE_USER')
                        : selected.remove('ROLE_USER'),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  value: selected.contains('ROLE_ADMIN'),
                  title: Text(strings.roleAdmin),
                  subtitle: isSelf ? Text(strings.adminSelfRoleBlocked) : null,
                  onChanged: isSelf
                      ? null
                      : (value) => setDialogState(
                          () => value == true
                              ? selected.add('ROLE_ADMIN')
                              : selected.remove('ROLE_ADMIN'),
                        ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                if (selected.isEmpty)
                  Text(
                    strings.adminAtLeastOneRole,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(strings.cancel),
              ),
              FilledButton(
                onPressed: selected.isEmpty
                    ? null
                    : () => Navigator.pop(context, selected.toList()),
                child: Text(strings.adminChangeRoles),
              ),
            ],
          );
        },
      ),
    );
    if (result == null || !context.mounted) return;
    try {
      await ref.read(adminRepositoryProvider).setUserRoles(user.id, result);
      if (context.mounted) onUpdated();
    } on Object catch (error) {
      if (!context.mounted) return;
      _showError(context, strings, error, () => _changeRoles(context, ref));
    }
  }

  void _showError(
    BuildContext context,
    AppLocalizations strings,
    Object error,
    VoidCallback retry,
  ) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(localizedFailure(strings, FailureMapper.from(error))),
        action: SnackBarAction(label: strings.retry, onPressed: retry),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          OutlinedButton(
            onPressed: isSelf ? null : () => _setEnabled(context, ref),
            child: Text(
              user.enabled ? strings.adminDisable : strings.adminEnable,
            ),
          ),
          OutlinedButton(
            onPressed: () => _changeRoles(context, ref),
            child: Text(strings.adminChangeRoles),
          ),
          if (isSelf)
            Padding(
              padding: const EdgeInsetsDirectional.all(8),
              child: Text(strings.adminSelfDisableBlocked),
            ),
        ],
      ),
    );
  }
}

class AdminUserDetailsScreen extends ConsumerStatefulWidget {
  const AdminUserDetailsScreen({required this.userId, super.key});

  final String userId;

  @override
  ConsumerState<AdminUserDetailsScreen> createState() =>
      _AdminUserDetailsScreenState();
}

class _AdminUserDetailsScreenState
    extends ConsumerState<AdminUserDetailsScreen> {
  late Future<AdminUser> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<AdminUser> _load() =>
      ref.read(adminRepositoryProvider).user(widget.userId);

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final currentUserId = ref.watch(sessionControllerProvider).user?.id;
    return AdminScaffold(
      title: strings.adminUserDetails,
      selectedRoute: '/admin/users',
      body: FutureBuilder<AdminUser>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(context, snapshot.error!, _reload);
          }
          final user = snapshot.data!;
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              _InfoTile(strings.username, user.username),
              _InfoTile(strings.email, user.email),
              _InfoTile(strings.adminUserId, user.id),
              _InfoTile(
                strings.adminRole,
                user.roles
                    .map(
                      (role) => role == 'ROLE_ADMIN'
                          ? strings.roleAdmin
                          : strings.roleUser,
                    )
                    .join(', '),
              ),
              _InfoTile(
                strings.adminEnabledFilter,
                user.enabled ? strings.adminEnabled : strings.adminDisabled,
              ),
              _InfoTile(
                strings.adminCreatedAt,
                MaterialLocalizations.of(context)
                    .formatMediumDate(user.createdAt.toLocal()),
              ),
              _InfoTile(
                strings.adminLastLogin,
                user.lastLoginAt == null
                    ? strings.adminAll
                    : MaterialLocalizations.of(context)
                          .formatMediumDate(user.lastLoginAt!.toLocal()),
              ),
              _InfoTile(
                strings.adminConversationCount,
                user.conversationCount.toString(),
              ),
              _InfoTile(
                strings.adminMessageCount,
                user.messageCount.toString(),
              ),
              AdminUserActions(
                user: user,
                isSelf: user.id == currentUserId,
                onUpdated: _reload,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(label),
    subtitle: SelectableText(value),
    minTileHeight: 64,
  );
}
