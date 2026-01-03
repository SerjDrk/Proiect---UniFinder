import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/question.dart';
import 'package:unifinder/domain/models/riasec_v2.dart';

final questionsProvider = FutureProvider<List<Question>>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getQuestions();
});

final riasecV2QuizProvider = FutureProvider<RiasecV2Quiz>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getRiasecV2Quiz();
});
