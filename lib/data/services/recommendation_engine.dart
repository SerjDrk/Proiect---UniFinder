import 'dart:math';

import 'package:unifinder/domain/models/program.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';

class Recommendation {
  Recommendation({
    required this.program,
    required this.score,
    required this.explanation,
  });

  final Program program;
  final double score; // 0..1
  final String explanation;
}

class RecommendationEngine {
  double cosineSimilarity(RiasecProfile user, RiasecProfile program) {
    final dot = user.dot(program);
    final mag = user.magnitude() * program.magnitude();
    if (mag == 0) return 0;
    return dot / mag;
  }

  List<Recommendation> recommend(RiasecProfile user, List<Program> programs, {int limit = 10}) {
    final normalizedUser = user.normalized();
    final results = programs
        .map((p) {
          final score = cosineSimilarity(normalizedUser, p.riasec);
          final top = _topMatchReasons(normalizedUser, p.riasec);
          final explanation = 'Potrivire puternica pe ${top.join(", ")}';
          return Recommendation(program: p, score: score, explanation: explanation);
        })
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));
    return results.take(limit).toList();
  }

  List<String> _topMatchReasons(RiasecProfile user, RiasecProfile program) {
    final userMap = user.toShortMap();
    final programMap = program.toShortMap();
    final entries = userMap.keys
        .map((k) => MapEntry(k, min(userMap[k] ?? 0, programMap[k] ?? 0)))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(2).map((e) => e.key).toList();
  }
}
