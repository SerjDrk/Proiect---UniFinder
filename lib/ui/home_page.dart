import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/test_result.dart';
import 'package:unifinder/features/profile/profile_providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);
    final seed = ref.watch(seedProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('UniFinder MD'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'old') {
                context.push('/test');
              } else if (value == 'v2') {
                context.push('/riasec-v2');
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'v2',
                child: Text('Test RIASEC v2 (Nou)'),
              ),
              const PopupMenuItem(
                value: 'old',
                child: Text('Test RIASEC (Vechi)'),
              ),
            ],
            icon: const Icon(Icons.edit_note_outlined),
            tooltip: 'Test RIASEC',
          )
        ],
      ),
      body: seed.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Eroare: $e')),
        data: (_) => Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              _HeroCard(onStartTest: () => context.push('/test')),
              const SizedBox(height: 12),
              history.when(
                data: (items) => _HistorySection(results: items),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Text('Nu s-a putut incarca istoricul: $e'),
              ),
              const SizedBox(height: 12),
              _QuickLinks(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onStartTest});
  final VoidCallback onStartTest;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Descopera programe potrivite profilului tau', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Completeaza testul psihologic RIASEC si obtine recomandari personalizate pentru universitatile din Moldova.'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => context.push('/riasec-v2'),
                    icon: const Icon(Icons.play_circle_fill),
                    label: const Text('Test RIASEC v2\n(24 întrebări)'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onStartTest,
                    icon: const Icon(Icons.play_circle_outline),
                    label: const Text('Test RIASEC\n(Clasic)'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HistorySection extends StatelessWidget {
  const _HistorySection({required this.results});
  final List<TestResult> results;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return Card(
        child: ListTile(
          title: const Text('Niciun rezultat inca'),
          subtitle: const Text('Completeaza testul pentru a vedea istoricul si recomandari.'),
          trailing: const Icon(Icons.insights_outlined),
        ),
      );
    }
    final latest = results.first;
    return Card(
      child: ListTile(
        title: const Text('Ultimul rezultat RIASEC'),
        subtitle: Text('${latest.code} • ${latest.createdAt.toLocal()}'),
        trailing: const Icon(Icons.bar_chart),
        onTap: () => GoRouter.of(context).go('/recommendations', extra: latest),
      ),
    );
  }
}

class _QuickLinks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _QuickTile(
          icon: Icons.auto_graph,
          label: 'Recomandari',
          onTap: () => context.go('/recommendations'),
        ),
        _QuickTile(
          icon: Icons.school,
          label: 'Universitati',
          onTap: () => context.go('/universities'),
        ),
        _QuickTile(
          icon: Icons.article_outlined,
          label: 'Ghid admitere',
          onTap: () => context.push('/admission/utm'),
        ),
      ],
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withAlpha((255 * 0.05).round()),
              blurRadius: 10,
            )
          ],
        ),
        width: 160,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: Theme.of(context).textTheme.titleMedium)),
          ],
        ),
      ),
    );
  }
}
