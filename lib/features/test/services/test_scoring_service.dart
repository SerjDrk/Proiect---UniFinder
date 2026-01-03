import 'package:collection/collection.dart';
import 'package:unifinder/domain/models/question.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';
import 'package:unifinder/domain/models/riasec_v2.dart';
import 'package:unifinder/domain/models/test_result.dart';

class TestScoringService {
  RiasecProfile calculateScores(List<Question> questions, Map<String, dynamic> responses) {
    final Map<String, double> totals = {'R': 0, 'I': 0, 'A': 0, 'S': 0, 'E': 0, 'C': 0};

    for (final question in questions) {
      final response = responses[question.id];
      if (response == null) continue;
      final weight = question.weight;
      switch (question.type) {
        case QuestionType.likert:
          final value = (response as num).toDouble();
          if (question.dimension != null) {
            totals[question.dimension!] = (totals[question.dimension!] ?? 0) + value * weight;
          }
          break;
        case QuestionType.binary:
          final boolValue = response is bool ? (response ? 1.0 : 0.0) : (response as num).toDouble();
          if (question.dimension != null) {
            totals[question.dimension!] = (totals[question.dimension!] ?? 0) + boolValue * 2 * weight;
          }
          break;
        case QuestionType.multi:
          final selected = response as String;
          final option = question.options.firstWhereOrNull((o) => o.label == selected);
          if (option != null) {
            totals[option.dimension] = (totals[option.dimension] ?? 0) + option.weight * 2 * weight;
          }
          break;
      }
    }

    final maxVal = totals.values.fold<double>(0, (prev, element) => element > prev ? element : prev);
    final normalized = maxVal == 0
        ? totals.map((k, v) => MapEntry(k, v.toDouble()))
        : totals.map((key, value) => MapEntry(key, (value / maxVal).clamp(0, 1).toDouble()));
    return RiasecProfile.fromMap(normalized);
  }

  List<UserAnswer> buildAnswers(Map<String, dynamic> responses) {
    return responses.entries
        .map((e) => UserAnswer(
              questionId: e.key,
              value: e.value is num ? (e.value as num).toDouble() : 1.0,
              selectedOption: e.value is String ? e.value as String : null,
            ))
        .toList();
  }

  RiasecProfile calculateRiasecV2Scores(List<RiasecV2Question> questions, Map<String, dynamic> responses) {
    final Map<String, double> totals = {'R': 0, 'I': 0, 'A': 0, 'S': 0, 'E': 0, 'C': 0};

    for (final question in questions) {
      final response = responses[question.id];
      if (response == null) continue;
      final weight = question.weight;
      switch (question.type) {
        case RiasecV2QuestionType.forcedPair:
          if (response == 'left' && question.left != null) {
            question.left!.weights.forEach((dim, w) {
              totals[dim] = (totals[dim] ?? 0) + w * weight;
            });
          } else if (response == 'right' && question.right != null) {
            question.right!.weights.forEach((dim, w) {
              totals[dim] = (totals[dim] ?? 0) + w * weight;
            });
          }
          break;
        case RiasecV2QuestionType.singleChoice:
          final selectedId = response as String;
          final option = question.options?.firstWhereOrNull((o) => o.id == selectedId);
          if (option != null) {
            option.weights.forEach((dim, w) {
              totals[dim] = (totals[dim] ?? 0) + w * weight;
            });
          }
          break;
        case RiasecV2QuestionType.likertDiscrete:
          final value = (response as num).toInt();
          final weights = question.weightsByValue?['$value'];
          if (weights != null) {
            weights.forEach((dim, w) {
              totals[dim] = (totals[dim] ?? 0) + w * weight;
            });
          }
          break;
      }
    }

    final maxVal = totals.values.fold<double>(0, (prev, element) => element > prev ? element : prev);
    final normalized = maxVal == 0
        ? totals.map((k, v) => MapEntry(k, v.toDouble()))
        : totals.map((key, value) => MapEntry(key, (value / maxVal).clamp(0, 1).toDouble()));
    return RiasecProfile.fromMap(normalized);
  }

  List<UserAnswer> buildRiasecV2Answers(Map<String, dynamic> responses) {
    return responses.entries
        .map((e) => UserAnswer(
              questionId: e.key,
              value: e.value is num ? (e.value as num).toDouble() : 1.0,
              selectedOption: e.value is String ? e.value as String : null,
            ))
        .toList();
  }
}
