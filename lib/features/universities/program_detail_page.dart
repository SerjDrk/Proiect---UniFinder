import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/program.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';
import 'package:unifinder/domain/models/university.dart';
import 'package:unifinder/features/profile/profile_providers.dart';
import 'package:unifinder/features/universities/university_providers.dart';
import 'package:url_launcher/url_launcher.dart';

class ProgramDetailPage extends ConsumerStatefulWidget {
  const ProgramDetailPage({super.key, required this.programId});

  final String programId;

  @override
  ConsumerState<ProgramDetailPage> createState() => _ProgramDetailPageState();
}

class _ProgramDetailPageState extends ConsumerState<ProgramDetailPage> {
  String? _compareUniversityId;

  @override
  Widget build(BuildContext context) {
    final program = ref.watch(programByIdProvider(widget.programId));
    final history = ref.watch(historyProvider);
    final universities = ref.watch(universitiesProvider);
    final programs = ref.watch(programsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Program universitar')),
      body: program.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Eroare: $e')),
        data: (prog) {
          if (prog == null) {
            return const Center(child: Text('Program indisponibil'));
          }
          final latestResult = history.maybeWhen(
            data: (list) => list.isNotEmpty ? list.first : null,
            orElse: () => null,
          );
          final engine = ref.read(recommendationEngineProvider);
          final match = latestResult != null
              ? engine.cosineSimilarity(
                      latestResult.scores.normalized(),
                      prog.riasec.normalized(),
                    ) *
                    100
              : null;
          final reasons = latestResult != null
              ? _topReasons(latestResult.scores, prog.riasec)
              : const <String>[];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(prog.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(
                'Universitate: ${prog.universityId} | ${prog.language} | ${prog.duration} | ${prog.form}',
              ),
              if (prog.tuition != null) Text('Taxe: ${prog.tuition}'),
              const SizedBox(height: 12),
              Text(prog.description),
              const SizedBox(height: 16),
              if (match != null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Potrivire estimata',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(value: match / 100),
                        const SizedBox(height: 4),
                        Text(
                          '${match.toStringAsFixed(1)}% - ${reasons.isNotEmpty ? "Pe ${reasons.join(", ")}" : latestResult?.code ?? ""}',
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Algoritm: cosine similarity intre vectorul tau RIASEC si profilul programului.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.edit_note_outlined),
                    title: const Text(
                      'Completeaza testul pentru a vedea potrivirea',
                    ),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () => context.push('/test'),
                  ),
                ),
              const SizedBox(height: 12),
              _Section(
                title: 'Cerinte admitere',
                children: prog.admissionRequirements
                    .map(
                      (e) => ListTile(
                        leading: const Icon(Icons.check_circle_outline),
                        title: Text(e),
                      ),
                    )
                    .toList(),
              ),
              _Section(
                title: 'Pasi admitere',
                children: prog.admissionSteps
                    .map(
                      (e) => ListTile(
                        leading: const Icon(Icons.format_list_numbered),
                        title: Text(e),
                      ),
                    )
                    .toList(),
              ),
              if (prog.positives.isNotEmpty || prog.negatives.isNotEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Plusuri / minusuri'),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            ...prog.positives.map(
                              (e) => Chip(label: Text('+ $e')),
                            ),
                            ...prog.negatives.map(
                              (e) => Chip(label: Text('- $e')),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              if (prog.applicationLink?.isNotEmpty ?? false)
                FilledButton.icon(
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    final uri = Uri.parse(prog.applicationLink!);
                    final opened = await launchUrl(
                      uri,
                      mode: LaunchMode.externalApplication,
                    );
                    if (!mounted) return;
                    if (!opened) {
                      messenger
                          .showSnackBar(const SnackBar(content: Text('Nu pot deschide link-ul')));
                    }
                  },
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Aplica online'),
                ),
              const SizedBox(height: 20),
              universities.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) =>
                    Text('Eroare la incarcarea universitatilor: $e'),
                data: (unis) {
                  final currentUni = unis.firstWhere(
                    (u) => u.id == prog.universityId,
                    orElse: () => unis.first,
                  );
                  final other = unis
                      .where((u) => u.id != currentUni.id)
                      .toList();
                  if (other.isNotEmpty && _compareUniversityId == null) {
                    _compareUniversityId = other.first.id;
                  }
                  return _ComparisonCard(
                    currentUniversityName: currentUni.name,
                    compareUniversityId: _compareUniversityId,
                    universities: unis,
                    programs: programs,
                    onChanged: (val) =>
                        setState(() => _compareUniversityId = val),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  List<String> _topReasons(RiasecProfile user, RiasecProfile program) {
    final userMap = user.toShortMap();
    final programMap = program.toShortMap();
    final entries =
        userMap.keys
            .map((k) => MapEntry(k, (userMap[k] ?? 0) + (programMap[k] ?? 0)))
            .toList()
          ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(3).map((e) => e.key).toList();
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  const _ComparisonCard({
    required this.currentUniversityName,
    required this.compareUniversityId,
    required this.universities,
    required this.programs,
    required this.onChanged,
  });

  final String currentUniversityName;
  final String? compareUniversityId;
  final AsyncValue<List<Program>> programs;
  final List<University> universities;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Compara cu alta universitate',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Alege:'),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: compareUniversityId,
                  items: universities
                      .where((u) => u.name != currentUniversityName)
                      .map<DropdownMenuItem<String>>(
                        (u) =>
                            DropdownMenuItem(value: u.id, child: Text(u.name)),
                      )
                      .toList(),
                  onChanged: onChanged,
                ),
              ],
            ),
            const SizedBox(height: 12),
            programs.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Text('Eroare la programe: $e'),
              data: (list) {
                final currentUni = universities.firstWhere(
                  (u) => u.name == currentUniversityName,
                );
                final currentPrograms = list
                    .where((p) => p.universityId == currentUni.id)
                    .toList();
                final comparePrograms = compareUniversityId == null
                    ? <Program>[]
                    : list
                          .where((p) => p.universityId == compareUniversityId)
                          .toList();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Numar programe: ${currentPrograms.length} vs ${comparePrograms.length}',
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Limbi disponibile: ${_langs(currentPrograms)} vs ${_langs(comparePrograms)}',
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Forme de studiu: ${_forms(currentPrograms)} vs ${_forms(comparePrograms)}',
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  String _langs(List<Program> items) =>
      items.map((e) => e.language).toSet().join(', ');
  String _forms(List<Program> items) =>
      items.map((e) => e.form).toSet().join(', ');
}
