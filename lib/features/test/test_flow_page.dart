import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/question.dart';
import 'package:unifinder/features/test/test_controller.dart';
import 'package:unifinder/features/test/test_providers.dart';

class TestFlowPage extends ConsumerStatefulWidget {
  const TestFlowPage({super.key});

  @override
  ConsumerState<TestFlowPage> createState() => _TestFlowPageState();
}

class _TestFlowPageState extends ConsumerState<TestFlowPage> {
  final PageController _controller = PageController();
  int currentIndex = 0;
  int? _initialPage;
  bool _initialApplied = false;

  @override
  void initState() {
    super.initState();
    _loadDraft();
  }

  Future<void> _loadDraft() async {
    final repo = ref.read(dataRepositoryProvider);
    final draft = await repo.getDraftResponses();
    final index = await repo.getTestProgress();
    if (!mounted) return;
    ref.read(testResponsesProvider.notifier).load(draft);
    setState(() {
      _initialPage = index;
      currentIndex = index ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = ref.watch(questionsProvider);
    final responses = ref.watch(testResponsesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Test psihologic RIASEC')),
      body: questions.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Eroare: $e')),
        data: (items) {
          final progress = items.isEmpty
              ? 0.0
              : (currentIndex + 1) / items.length;
          final allAnswered = responses.length == items.length &&
              responses.values.every((v) => v != null);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(value: progress),
                    const SizedBox(height: 8),
                    Text('Intrebarea ${currentIndex + 1} / ${items.length}'),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: items.length,
                  onPageChanged: (i) async {
                    setState(() => currentIndex = i);
                    await ref.read(dataRepositoryProvider).saveTestProgress(i);
                  },
                  itemBuilder: (context, index) {
                    final q = items[index];
                    if (_initialPage != null && !_initialApplied) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        final target = _initialPage!.clamp(0, items.length - 1);
                        _controller.jumpToPage(target);
                        setState(() {
                          currentIndex = target;
                          _initialApplied = true;
                        });
                      });
                    }
                    return Padding(
                      padding: const EdgeInsets.all(12),
                      child: _QuestionTile(
                        question: q,
                        value: responses[q.id],
                        onChanged: (val) async {
                          ref
                              .read(testResponsesProvider.notifier)
                              .setAnswer(q.id, val);
                          final latest = ref.read(testResponsesProvider);
                          await ref
                              .read(dataRepositoryProvider)
                              .saveDraftResponses(latest);
                        },
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: currentIndex > 0
                            ? () {
                                _controller.previousPage(
                                  duration: const Duration(milliseconds: 200),
                                  curve: Curves.easeInOut,
                                );
                              }
                            : null,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Inapoi'),
                      ),
                      const Spacer(),
                      if (currentIndex < items.length - 1)
                        FilledButton.icon(
                          onPressed: () {
                            // save current progress even if user did not interact yet
                            ref
                                .read(testResponsesProvider.notifier)
                                .setAnswer(items[currentIndex].id, responses[items[currentIndex].id] ?? 3.0);
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text('Inainte'),
                        )
                      else
                        FilledButton.icon(
                          onPressed: allAnswered
                              ? () async {
                            final messenger = ScaffoldMessenger.of(context);
                            final router = GoRouter.of(context);
                            final scoring = ref.read(
                              testScoringServiceProvider,
                            );
                            final result = scoring.calculateScores(
                              items,
                              responses,
                            );
                            final answers = scoring.buildAnswers(responses);
                            final repo = ref.read(dataRepositoryProvider);
                            final saved = await repo.saveResult(
                              result,
                              answers,
                            );
                            await repo.clearDraft();
                            if (!mounted) return;
                            ref.read(testResponsesProvider.notifier).clear();
                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text('Rezultat salvat'),
                              ),
                            );
                            router.go('/recommendations', extra: saved);
                          }
                              : () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Te rugam sa raspunzi la toate intrebarile inainte de finalizare.',
                                      ),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.done_all),
                          label: const Text('Finalizare'),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _QuestionTile extends StatelessWidget {
  const _QuestionTile({
    required this.question,
    required this.value,
    required this.onChanged,
  });

  final Question question;
  final dynamic value;
  final ValueChanged<dynamic> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question.text, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _buildInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildInput() {
    switch (question.type) {
      case QuestionType.likert:
        final current = (value is num ? value.toDouble() : 3.0).clamp(1.0, 5.0);
        return Column(
          children: [
            Slider(
              value: current,
              min: 1,
              max: 5,
              divisions: 4,
              label: current.toStringAsFixed(0),
              onChanged: onChanged,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [Text('Dezacord'), Text('Acord total')],
            ),
          ],
        );
      case QuestionType.binary:
        final boolVal = value == null
            ? false
            : value == true || value == 1 || value == 1.0;
        return SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Da / Nu'),
          value: boolVal,
          onChanged: (v) => onChanged(v),
        );
      case QuestionType.multi:
        return Wrap(
          spacing: 8,
          children: question.options
              .map(
                (opt) => ChoiceChip(
                  label: Text(opt.label),
                  selected: value == opt.label,
                  onSelected: (_) => onChanged(opt.label),
                ),
              )
              .toList(),
        );
    }
  }
}
