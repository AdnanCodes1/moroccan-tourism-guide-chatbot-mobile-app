import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_scaffold.dart';
import 'admin_widgets.dart';

class AdminSettingsScreen extends ConsumerStatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  ConsumerState<AdminSettingsScreen> createState() =>
      _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends ConsumerState<AdminSettingsScreen> {
  late Future<AdminSettings> _future;

  @override
  void initState() {
    super.initState();
    _future = ref.read(adminRepositoryProvider).settings();
  }

  void _reload() {
    setState(() {
      _future = ref.read(adminRepositoryProvider).settings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AdminScaffold(
      title: strings.adminSettings,
      selectedRoute: '/admin/settings',
      body: FutureBuilder<AdminSettings>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return adminLoadError(context, snapshot.error!, _reload);
          }
          final settings = snapshot.data!;
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              _Setting(strings.adminGenerationModel, settings.generationModel),
              _Setting(strings.adminEmbeddingModel, settings.embeddingModel),
              _Setting(
                strings.adminEmbeddingDimensions,
                settings.embeddingDimensions,
              ),
              _Setting(strings.adminRetrievalTopK, settings.retrievalTopK),
              _Setting(
                strings.adminChunkTargetTokens,
                settings.chunkTargetTokens,
              ),
              _Setting(
                strings.adminChunkMaximumTokens,
                settings.chunkMaximumTokens,
              ),
              _Setting(
                strings.adminChunkOverlapTokens,
                settings.chunkOverlapTokens,
              ),
              _Setting(
                strings.adminSimilarityThreshold,
                settings.similarityThreshold,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Setting extends StatelessWidget {
  const _Setting(this.label, this.value);

  final String label;
  final Object value;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      title: Text(label),
      subtitle: SelectableText(value.toString()),
      minTileHeight: 72,
    ),
  );
}
