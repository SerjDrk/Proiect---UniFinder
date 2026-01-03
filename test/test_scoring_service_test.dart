import 'package:flutter_test/flutter_test.dart';
import 'package:unifinder/domain/models/question.dart';
import 'package:unifinder/features/test/services/test_scoring_service.dart';

void main() {
  final service = TestScoringService();

  test('calculateScores normalizes values and builds code', () {
    final questions = [
      Question(id: 'q1', text: 'Q1', type: QuestionType.likert, dimension: 'R', weight: 1),
      Question(id: 'q2', text: 'Q2', type: QuestionType.binary, dimension: 'I', weight: 1),
      Question(id: 'q3', text: 'Q3', type: QuestionType.multi, options: [const QuestionOption(label: 'opt', dimension: 'A')]),
    ];
    final responses = {'q1': 5, 'q2': true, 'q3': 'opt'};
    final scores = service.calculateScores(questions, responses);
    expect(scores.realistic, greaterThan(0));
    expect(scores.investigative, greaterThan(0));
    expect(scores.artistic, greaterThan(0));
    expect(scores.topCode().length, 3);
  });

  test('buildAnswers captures values', () {
    final responses = {'q1': 4, 'q2': 'Option'};
    final answers = service.buildAnswers(responses);
    expect(answers.length, 2);
    expect(answers.first.questionId, 'q1');
    expect(answers.first.value, 4);
  });
}
