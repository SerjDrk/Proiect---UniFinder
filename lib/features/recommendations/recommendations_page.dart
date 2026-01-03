import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/data/services/recommendation_engine.dart';
import 'package:unifinder/domain/models/test_result.dart';
import 'package:unifinder/features/profile/profile_providers.dart';
import 'package:unifinder/features/recommendations/handwriting_service.dart';
import 'package:unifinder/features/recommendations/widgets/riasec_chart.dart';
import 'package:unifinder/features/universities/university_providers.dart';
import 'package:image_picker/image_picker.dart';

class RecommendationsPage extends ConsumerStatefulWidget {
  const RecommendationsPage({super.key});

  @override
  ConsumerState<RecommendationsPage> createState() => _RecommendationsPageState();
}

class _RecommendationsPageState extends ConsumerState<RecommendationsPage> {
  String query = '';
  String? language;
  String? form;
  String? duration;

  @override
  Widget build(BuildContext context) {
    final history = ref.watch(historyProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recomandari'),
      ),
      body: history.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Eroare: $e')),
        data: (results) {
          if (results.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Completeaza testul pentru a primi recomandari'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.push('/test'),
                    child: const Text('Start test'),
                  ),
                ],
              ),
            );
          }
          final latest = results.first;
          return _RecommendationsContent(
            latest: latest,
            query: query,
            onQuery: (value) => setState(() => query = value),
            language: language,
            form: form,
            duration: duration,
            onFiltersChanged: (lang, fr, dur) => setState(() {
              language = lang;
              form = fr;
              duration = dur;
            }),
          );
        },
      ),
    );
  }
}

class _RecommendationsContent extends ConsumerWidget {
  const _RecommendationsContent({required this.latest, required this.query, required this.onQuery, required this.language, required this.form, required this.duration, required this.onFiltersChanged});

  final TestResult latest;
  final String query;
  final ValueChanged<String> onQuery;
  final String? language;
  final String? form;
  final String? duration;
  final void Function(String?, String?, String?) onFiltersChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programs = ref.watch(programsProvider);
    return programs.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Eroare: $e')),
      data: (items) {
        var filtered = items.where((p) => query.isEmpty || p.name.toLowerCase().contains(query.toLowerCase()) || p.description.toLowerCase().contains(query.toLowerCase())).toList();
        if (language != null && language!.isNotEmpty) {
          filtered = filtered.where((p) => p.language.toLowerCase().contains(language!.toLowerCase())).toList();
        }
        if (form != null && form!.isNotEmpty) {
          filtered = filtered.where((p) => p.form.toLowerCase().contains(form!.toLowerCase())).toList();
        }
        if (duration != null && duration!.isNotEmpty) {
          filtered = filtered.where((p) => p.duration.toLowerCase().contains(duration!.toLowerCase())).toList();
        }
        final engine = ref.read(recommendationEngineProvider);
        final recs = engine.recommend(latest.scores, filtered, limit: 20);
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Profilul tau: ${latest.code}', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    RiasecChart(profile: latest.scores),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cauta program (text/handwriting/scan)'),
                    onChanged: onQuery,
                  ),
                ),
                IconButton(
                  tooltip: 'Scriere de mana',
                  icon: const Icon(Icons.gesture),
                  onPressed: () => _openHandwriting(context),
                ),
                IconButton(
                  tooltip: 'Scanare text',
                  icon: const Icon(Icons.camera_alt_outlined),
                  onPressed: () => _openScan(context),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _FilterChip(
                  label: 'Limba RO/EN/RU',
                  value: language != null,
                  onSelected: (v) => onFiltersChanged(v ? 'RO' : null, form, duration),
                ),
                _FilterChip(
                  label: 'Forma zi/ifr',
                  value: form != null,
                  onSelected: (v) => onFiltersChanged(language, v ? 'zi' : null, duration),
                ),
                _FilterChip(
                  label: 'Durata 3-4 ani',
                  value: duration != null,
                  onSelected: (v) => onFiltersChanged(language, form, v ? '4' : null),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...recs.map((rec) => _RecommendationTile(rec: rec)),
          ],
        );
      },
    );
  }

  void _openHandwriting(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(12),
        child: HandwritingCanvas(
          onRecognized: (text) => onQuery(text),
        ),
      ),
    );
  }

  void _openScan(BuildContext context) async {
    final service = HandwritingService();
    final text = await service.recognizeTextFromImage(ImageSource.camera);
    if (text != null) {
      onQuery(text);
    }
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.value, required this.onSelected});
  final String label;
  final bool value;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: value,
      onSelected: onSelected,
    );
  }
}
class _RecommendationTile extends ConsumerWidget {
  const _RecommendationTile({required this.rec});
  final Recommendation rec;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesIdsProvider);
    return Card(
      child: ListTile(
        title: Text(rec.program.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${(rec.score * 100).toStringAsFixed(1)}% - ${rec.explanation}'),
            const SizedBox(height: 4),
            Wrap(
              spacing: 6,
              children: [
                Chip(label: Text(rec.program.language)),
                Chip(label: Text(rec.program.duration)),
                Chip(label: Text('Forma: ${rec.program.form}')),
              ],
            ),
          ],
        ),
        trailing: favorites.when(
          data: (ids) => IconButton(
            icon: Icon(ids.contains(rec.program.id) ? Icons.favorite : Icons.favorite_border),
            onPressed: () async {
              await ref.read(dataRepositoryProvider).toggleFavorite(rec.program.id);
              ref.invalidate(favoritesIdsProvider);
              ref.invalidate(favoritesProvider);
            },
          ),
          loading: () => const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          error: (error, stack) => const SizedBox.shrink(),
        ),
        onTap: () => context.push('/program/${rec.program.id}'),
      ),
    );
  }
}
