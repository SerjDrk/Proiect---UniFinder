import 'dart:convert';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/data/local/app_database.dart' as db;
import 'package:unifinder/domain/models/riasec_v2.dart';
import 'package:unifinder/features/test/test_providers.dart';
import 'package:unifinder/features/test/riasec_v2_session.dart';

class RiasecV2FlowPage extends ConsumerStatefulWidget {
  const RiasecV2FlowPage({super.key});

  @override
  ConsumerState<RiasecV2FlowPage> createState() => _RiasecV2FlowPageState();
}

class _RiasecV2FlowPageState extends ConsumerState<RiasecV2FlowPage> {
  bool _isLoading = false;
  String? _error;
  String? _debugResultId;
  int _debugAnswersCount = 0;
  String _debugScoresJson = '{}';

  void _logError(String message, Object error, StackTrace stackTrace) {
    if (!kDebugMode) return;
    debugPrint('$message: $error\n$stackTrace');
  }

  @override
  void initState() {
    super.initState();
    _initSession();
  }

  Future<void> _initSession() async {
    try {
      final db = ref.read(databaseProvider);
      await ref.read(riasecV2SessionProvider.notifier).start(db);
      final resultId = ref.read(riasecV2SessionProvider).resultId;
      _debugResultId = resultId;
      if (kDebugMode && resultId != null) {
        debugPrint('[RIASEC_V2] created resultId=$resultId');
        await _refreshDebugSnapshot(db, resultId);
      }
    } catch (e, stack) {
      if (mounted) {
        setState(() => _error = 'Eroare la inițializare: $e');
      }
      _logError('Session init error', e, stack);
    }
  }

  Future<void> _onResponseChanged(String questionId, AnswerDraft answer) async {
    try {
      ref.read(riasecV2SessionProvider.notifier).setAnswer(questionId, answer);
      HapticFeedback.lightImpact();
      if (kDebugMode) {
        debugPrint('[RIASEC_V2] set answer qId=$questionId value=${answer.value} selected=${answer.selectedOption}');
      }
    } catch (e, stack) {
      _logError('Response change error', e, stack);
    }
  }

  bool _canProceed(RiasecV2Question question, AnswerDraft? answer) {
    if (answer == null) return false;
    return switch (question.type) {
      RiasecV2QuestionType.forcedPair =>
        answer.selectedOption == 'left' || answer.selectedOption == 'right',
      RiasecV2QuestionType.singleChoice =>
        answer.selectedOption != null && answer.selectedOption!.isNotEmpty,
      RiasecV2QuestionType.likertDiscrete => answer.value != null,
    };
  }

  Future<void> _next(RiasecV2Quiz quiz) async {
    if (_isLoading) return;

    try {
      setState(() => _isLoading = true);
      final session = ref.read(riasecV2SessionProvider);
      final currentQ = quiz.questions[session.index];
      final answer = session.answers[currentQ.id];

      if (answer == null || !_canProceed(currentQ, answer)) {
        setState(() => _isLoading = false);
        return;
      }

      // Save answer to database
      final database = ref.read(databaseProvider);
      await database.into(database.userAnswersTable).insertOnConflictUpdate(
            db.UserAnswersTableCompanion(
              resultId: Value(session.resultId!),
              questionId: Value(currentQ.id),
              value: Value<double>(answer.value ?? 0.0),
              selectedOption: answer.selectedOption != null
                  ? Value<String?>(answer.selectedOption)
                  : const Value.absent(),
            ),
          );
      if (kDebugMode) {
        debugPrint(
          '[RIASEC_V2] saved answer resultId=${session.resultId} qId=${currentQ.id} value=${answer.value} selected=${answer.selectedOption}',
        );
      }
      await _refreshDebugSnapshot(database, session.resultId!);

      if (session.index < quiz.questions.length - 1) {
        ref.read(riasecV2SessionProvider.notifier).next();
        setState(() => _isLoading = false);
        
        if (_shouldShowCheckpoint(quiz)) {
          _showCheckpoint(quiz);
        }
      } else {
        await _finish(quiz);
      }
    } catch (e, stack) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = 'Eroare la salvare: $e';
        });
      }
      _logError('Next error', e, stack);
    }
  }

  Future<void> _previous() async {
    try {
      ref.read(riasecV2SessionProvider.notifier).previous();
    } catch (e, stack) {
      _logError('Previous error', e, stack);
    }
  }

  bool _shouldShowCheckpoint(RiasecV2Quiz quiz) {
    final session = ref.read(riasecV2SessionProvider);
    return (session.index + 1) % quiz.uiHints.checkpointsEvery == 0 &&
        session.index < quiz.questions.length - 1;
  }

  void _showCheckpoint(RiasecV2Quiz quiz) {
    final session = ref.read(riasecV2SessionProvider);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(quiz.uiHints.microcopy.checkpointTitle),
        content: Text(
          quiz.uiHints.microcopy.checkpointSubtitle.replaceAll(
            '{minutes_left}',
            ((session.index + 1) ~/ quiz.uiHints.checkpointsEvery * 2).toString(),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Continuă'),
          ),
        ],
      ),
    );
  }

  Future<void> _finish(RiasecV2Quiz quiz) async {
    try {
      final session = ref.read(riasecV2SessionProvider);
      final database = ref.read(databaseProvider);

      // Calculate scores
      final scores = _computeScores(quiz, session.answers);
      if (kDebugMode) {
        debugPrint('[RIASEC_V2] computed scores=$scores');
      }

      // Update TestResultsTable with scores
      await database.update(database.testResultsTable).replace(
            db.TestResultsTableCompanion(
              id: Value(session.resultId!),
              code: const Value('RIASEC_V2'),
              scoresJson: Value(jsonEncode(scores)),
              createdAt: Value(DateTime.now()),
            ),
          );
      await _refreshDebugSnapshot(database, session.resultId!);
      if (kDebugMode) {
        debugPrint(
          '[RIASEC_V2] updated result ${session.resultId} scoresJson=${jsonEncode(scores)} answersCount=$_debugAnswersCount',
        );
      }

      // Reset session
      ref.read(riasecV2SessionProvider.notifier).reset();

      if (!mounted) return;
      context.go('/recommendations');
    } catch (e, stack) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = 'Eroare la finalizare: $e';
        });
      }
      _logError('Finish error', e, stack);
    }
  }

  Map<String, double> _computeScores(
      RiasecV2Quiz quiz, Map<String, AnswerDraft> answers) {
    final scores = {'R': 0.0, 'I': 0.0, 'A': 0.0, 'S': 0.0, 'E': 0.0, 'C': 0.0};

    for (final q in quiz.questions) {
      final a = answers[q.id];
      if (a == null) continue;
      if (!_canProceed(q, a)) continue;

      Map<String, num> weights = {};

      switch (q.type) {
        case RiasecV2QuestionType.forcedPair:
          weights = (a.selectedOption == 'left') ? q.left!.weights : q.right!.weights;
          break;
        case RiasecV2QuestionType.singleChoice:
          final opt = q.options!.firstWhere((o) => o.id == a.selectedOption);
          weights = opt.weights;
          break;
        case RiasecV2QuestionType.likertDiscrete:
          final key = (a.value ?? 0).toInt().toString();
          weights = q.weightsByValue?[key] ?? {};
          break;
      }

      for (final e in weights.entries) {
        scores[e.key] = (scores[e.key] ?? 0) + (e.value.toDouble() * q.weight);
      }
    }
    return scores;
  }

  Future<void> _refreshDebugSnapshot(db.AppDatabase database, String resultId) async {
    try {
      final countExp = database.userAnswersTable.id.count();
      final countRow = await (database.selectOnly(database.userAnswersTable)
            ..addColumns([countExp])
            ..where(database.userAnswersTable.resultId.equals(resultId)))
          .getSingle();
      final count = countRow.read(countExp) ?? 0;

      final resultRow = await (database.select(database.testResultsTable)
            ..where((tbl) => tbl.id.equals(resultId)))
          .getSingleOrNull();
      setState(() {
        _debugResultId = resultId;
        _debugAnswersCount = count;
        _debugScoresJson = resultRow?.scoresJson ?? _debugScoresJson;
      });
    } catch (e, stack) {
      _logError('Debug snapshot error', e, stack);
    }
  }

  @override
  Widget build(BuildContext context) {
    final quizAsync = ref.watch(riasecV2QuizProvider);
    return quizAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Eroare la încărcarea RIASEC V2:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              Text('Error: $error', style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Text('StackTrace: $stackTrace'),
                ),
              ),
            ],
          ),
        ),
      ),
      data: (quiz) => _buildQuizContent(quiz),
    );
  }

  Widget _buildQuizContent(RiasecV2Quiz quiz) {
    final session = ref.watch(riasecV2SessionProvider);
    final currentQ = quiz.questions[session.index];
    final answer = session.answers[currentQ.id];
    final canProceed = _canProceed(currentQ, answer);
    final progress = (session.index + 1) / quiz.questions.length;
    final remainingQuestions = quiz.questions.length - session.index - 1;

    if (_error != null) {
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Eroare:', style: TextStyle(fontSize: 18, color: Colors.red)),
              const SizedBox(height: 16),
              Text(_error!),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _error = null;
                    _isLoading = false;
                  });
                  _initSession();
                },
                child: const Text('Incearca din nou'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  ref.read(riasecV2SessionProvider.notifier).reset();
                  setState(() {
                    _error = null;
                    _isLoading = false;
                  });
                  _initSession();
                },
                child: const Text('Reseteaza testul'),
              ),
            ],
          ),
        ),
      );
    }

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(quiz.meta.title),
            automaticallyImplyLeading: false,
          ),
          body: Column(
        children: [
          LinearProgressIndicator(value: progress),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Întrebarea ${session.index + 1}/${quiz.questions.length}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (remainingQuestions > 0)
                  Text(
                    'Mai ai $remainingQuestions întrebări',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              children: [
                _RiasecV2QuestionWidget(
                  question: currentQ,
                  answer: answer,
                  onChanged: (val) => _onResponseChanged(currentQ.id, val),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: (_isLoading || session.index == 0) ? null : _previous,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Înapoi'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: (canProceed && !_isLoading) ? () => _next(quiz) : null,
                      icon: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.arrow_forward),
                      label: Text(
                        session.index < quiz.questions.length - 1 ? 'Înainte' : 'Finalizează',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
          ),
        ),
        if (kDebugMode)
          Positioned(
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DefaultTextStyle(
                style: const TextStyle(color: Colors.white, fontSize: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('resultId: ${_debugResultId ?? "-"}'),
                    Text('answers: $_debugAnswersCount'),
                    Text('scores: $_debugScoresJson'),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _RiasecV2QuestionWidget extends StatelessWidget {
  const _RiasecV2QuestionWidget({
    required this.question,
    required this.answer,
    required this.onChanged,
  });

  final RiasecV2Question question;
  final AnswerDraft? answer;
  final ValueChanged<AnswerDraft> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              question.body,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 32),
            _buildInput(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(BuildContext context) {
    switch (question.type) {
      case RiasecV2QuestionType.forcedPair:
        return _buildForcedPair(context);
      case RiasecV2QuestionType.singleChoice:
        return _buildSingleChoice(context);
      case RiasecV2QuestionType.likertDiscrete:
        return _buildLikertDiscrete(context);
    }
  }

  Widget _buildForcedPair(BuildContext context) {
    final selected = answer?.selectedOption;
    return Row(
      children: [
        Expanded(
          child: _ChoiceCard(
            label: question.left!.label,
            isSelected: selected == 'left',
            onTap: () {
              HapticFeedback.lightImpact();
              onChanged(const AnswerDraft(selectedOption: 'left'));
            },
          ),
        ),
        const SizedBox(width: 16),
        const Text('sau', style: TextStyle(fontSize: 18)),
        const SizedBox(width: 16),
        Expanded(
          child: _ChoiceCard(
            label: question.right!.label,
            isSelected: selected == 'right',
            onTap: () {
              HapticFeedback.lightImpact();
              onChanged(const AnswerDraft(selectedOption: 'right'));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSingleChoice(BuildContext context) {
    final selected = answer?.selectedOption;
    return Column(
      children: question.options!.map((option) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _ChoiceCard(
            label: option.label,
            isSelected: selected == option.id,
            onTap: () {
              HapticFeedback.lightImpact();
              onChanged(AnswerDraft(selectedOption: option.id));
            },
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLikertDiscrete(BuildContext context) {
    final selected = answer?.value?.toInt();
    return Column(
      children: question.scale!.map((scaleValue) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _ChoiceCard(
            label: scaleValue.label,
            isSelected: selected == scaleValue.value,
            onTap: () {
              HapticFeedback.lightImpact();
              onChanged(AnswerDraft(value: scaleValue.value.toDouble()));
            },
          ),
        );
      }).toList(),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? Theme.of(context).primaryColor.withValues(alpha: 0.1) : null,
        ),
        child: Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: isSelected ? FontWeight.bold : null,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
