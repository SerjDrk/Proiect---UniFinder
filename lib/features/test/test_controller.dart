import 'package:flutter_riverpod/flutter_riverpod.dart';

final testResponsesProvider = StateNotifierProvider<TestResponsesController, Map<String, dynamic>>(
  (ref) => TestResponsesController(),
);

class TestResponsesController extends StateNotifier<Map<String, dynamic>> {
  TestResponsesController() : super({});

  void setAnswer(String questionId, dynamic value) {
    state = {...state, questionId: value};
  }

  void load(Map<String, dynamic> initial) {
    state = initial;
  }

  void clear() => state = {};
}
