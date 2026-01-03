import 'package:freezed_annotation/freezed_annotation.dart';

part 'question.freezed.dart';
part 'question.g.dart';

enum QuestionType { likert, multi, binary }

@freezed
class QuestionOption with _$QuestionOption {
  const factory QuestionOption({
    required String label,
    @Default('') String dimension,
    @Default(1.0) double weight,
  }) = _QuestionOption;

  factory QuestionOption.fromJson(Map<String, dynamic> json) => _$QuestionOptionFromJson(json);
}

@freezed
class Question with _$Question {
  const factory Question({
    required String id,
    required String text,
    @Default(QuestionType.likert) QuestionType type,
    String? dimension,
    @Default(1.0) double weight,
    @Default(<QuestionOption>[]) List<QuestionOption> options,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);
}
