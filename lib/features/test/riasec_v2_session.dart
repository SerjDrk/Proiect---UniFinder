import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:unifinder/data/local/app_database.dart' as db;

class AnswerDraft {
  final double? value; // for likert_discrete
  final String? selectedOption; // for single_choice/forced_pair

  const AnswerDraft({this.value, this.selectedOption});

  @override
  String toString() => 'AnswerDraft(value: $value, selectedOption: $selectedOption)';
}

class RiasecV2SessionState {
  final String? resultId;
  final int index;
  final Map<String, AnswerDraft> answers; // questionId -> answer

  const RiasecV2SessionState({
    this.resultId,
    this.index = 0,
    this.answers = const {},
  });

  RiasecV2SessionState copyWith({
    String? resultId,
    int? index,
    Map<String, AnswerDraft>? answers,
  }) {
    return RiasecV2SessionState(
      resultId: resultId ?? this.resultId,
      index: index ?? this.index,
      answers: answers ?? this.answers,
    );
  }
}

class RiasecV2SessionNotifier extends Notifier<RiasecV2SessionState> {
  @override
  RiasecV2SessionState build() => const RiasecV2SessionState();

  Future<void> start(db.AppDatabase database) async {
    // Don't recreate if already started
    if (state.resultId != null) return;

    final id = const Uuid().v4();
    await database.into(database.testResultsTable).insert(
          db.TestResultsTableCompanion.insert(
            id: id,
            code: 'RIASEC_V2',
            scoresJson: '{}',
            createdAt: DateTime.now(),
          ),
        );
    state = RiasecV2SessionState(resultId: id, index: 0, answers: const {});
  }

  void setAnswer(String questionId, AnswerDraft answer) {
    final updatedAnswers = Map<String, AnswerDraft>.from(state.answers);
    updatedAnswers[questionId] = answer;
    state = state.copyWith(answers: updatedAnswers);
  }

  void next() {
    state = state.copyWith(index: state.index + 1);
  }

  void previous() {
    if (state.index > 0) {
      state = state.copyWith(index: state.index - 1);
    }
  }

  void reset() {
    state = const RiasecV2SessionState();
  }
}

final riasecV2SessionProvider =
    NotifierProvider<RiasecV2SessionNotifier, RiasecV2SessionState>(
  RiasecV2SessionNotifier.new,
);
