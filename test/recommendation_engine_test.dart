import 'package:flutter_test/flutter_test.dart';
import 'package:unifinder/data/services/recommendation_engine.dart';
import 'package:unifinder/domain/models/program.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';

void main() {
  final engine = RecommendationEngine();
  final user = const RiasecProfile(realistic: 0.2, investigative: 0.9, artistic: 0.2, social: 0.3, enterprising: 0.2, conventional: 0.5);

  Program program(String id, Map<String, double> vec) => Program(
        id: id,
        name: id,
        universityId: 'u',
        facultyId: 'f',
        website: '',
        description: '',
        language: 'RO',
        duration: '3',
        form: 'zi',
        admissionRequirements: const [],
        admissionSteps: const [],
        applicationLink: '',
        positives: const [],
        negatives: const [],
        riasec: RiasecProfile.fromMap(vec),
      );

  test('cosine similarity returns value between 0 and 1', () {
    final p = program('p1', {'R': 0.1, 'I': 0.8, 'A': 0.3, 'S': 0.2, 'E': 0.2, 'C': 0.4});
    final sim = engine.cosineSimilarity(user, p.riasec);
    expect(sim, inInclusiveRange(0, 1));
  });

  test('recommend returns sorted list', () {
    final programs = [
      program('p1', {'R': 0.1, 'I': 0.8, 'A': 0.2, 'S': 0.3, 'E': 0.4, 'C': 0.5}),
      program('p2', {'R': 0.9, 'I': 0.2, 'A': 0.2, 'S': 0.2, 'E': 0.2, 'C': 0.2}),
    ];
    final recs = engine.recommend(user, programs, limit: 2);
    expect(recs.first.score, greaterThanOrEqualTo(recs.last.score));
  });
}
