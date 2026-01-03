// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'riasec_v2.freezed.dart';
part 'riasec_v2.g.dart';

@freezed
class RiasecV2Meta with _$RiasecV2Meta {
  const factory RiasecV2Meta({
    @JsonKey(name: 'schema_version') required String schemaVersion,
    @JsonKey(name: 'generated_at') required String generatedAt,
    @JsonKey(name: 'quiz_id') required String quizId,
    required String title,
    required String language,
    @JsonKey(name: 'estimated_minutes') required int estimatedMinutes,
    required RiasecV2Scoring scoring,
  }) = _RiasecV2Meta;

  factory RiasecV2Meta.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2MetaFromJson(json);
}

@freezed
class RiasecV2Scoring with _$RiasecV2Scoring {
  const factory RiasecV2Scoring({
    required List<String> dimensions,
    required String method,
    String? notes,
  }) = _RiasecV2Scoring;

  factory RiasecV2Scoring.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2ScoringFromJson(json);
}

@freezed
class RiasecV2Dimension with _$RiasecV2Dimension {
  const factory RiasecV2Dimension({
    required String code,
    required String name,
  }) = _RiasecV2Dimension;

  factory RiasecV2Dimension.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2DimensionFromJson(json);
}

@freezed
class RiasecV2UiHints with _$RiasecV2UiHints {
  const factory RiasecV2UiHints({
    @JsonKey(name: 'question_card_style') required String questionCardStyle,
    @JsonKey(name: 'answer_style') required String answerStyle,
    required RiasecV2Microcopy microcopy,
    @JsonKey(name: 'checkpoints_every') required int checkpointsEvery,
  }) = _RiasecV2UiHints;

  factory RiasecV2UiHints.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2UiHintsFromJson(json);
}

@freezed
class RiasecV2Microcopy with _$RiasecV2Microcopy {
  const factory RiasecV2Microcopy({
    @JsonKey(name: 'next_disabled') required String nextDisabled,
    @JsonKey(name: 'checkpoint_title') required String checkpointTitle,
    @JsonKey(name: 'checkpoint_subtitle') required String checkpointSubtitle,
  }) = _RiasecV2Microcopy;

  factory RiasecV2Microcopy.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2MicrocopyFromJson(json);
}

enum RiasecV2QuestionType {
  @JsonValue('forced_pair')
  forcedPair,
  @JsonValue('single_choice')
  singleChoice,
  @JsonValue('likert_discrete')
  likertDiscrete,
}

@freezed
class RiasecV2Question with _$RiasecV2Question {
  const factory RiasecV2Question({
    required String id,
    required RiasecV2QuestionType type,
    required String body,
    required double weight,
    RiasecV2ForcedPair? left,
    RiasecV2ForcedPair? right,
    List<RiasecV2Option>? options,
    List<RiasecV2ScaleValue>? scale,
    @JsonKey(name: 'weights_by_value') Map<String, Map<String, double>>? weightsByValue,
  }) = _RiasecV2Question;

  factory RiasecV2Question.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2QuestionFromJson(json);
}

@freezed
class RiasecV2ForcedPair with _$RiasecV2ForcedPair {
  const factory RiasecV2ForcedPair({
    required String label,
    required Map<String, double> weights,
  }) = _RiasecV2ForcedPair;

  factory RiasecV2ForcedPair.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2ForcedPairFromJson(json);
}

@freezed
class RiasecV2Option with _$RiasecV2Option {
  const factory RiasecV2Option({
    required String id,
    required String label,
    required Map<String, double> weights,
  }) = _RiasecV2Option;

  factory RiasecV2Option.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2OptionFromJson(json);
}

@freezed
class RiasecV2ScaleValue with _$RiasecV2ScaleValue {
  const factory RiasecV2ScaleValue({
    required int value,
    required String label,
  }) = _RiasecV2ScaleValue;

  factory RiasecV2ScaleValue.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2ScaleValueFromJson(json);
}

@freezed
class RiasecV2Quiz with _$RiasecV2Quiz {
  const factory RiasecV2Quiz({
    required RiasecV2Meta meta,
    required List<RiasecV2Dimension> dimensions,
    @JsonKey(name: 'ui_hints') required RiasecV2UiHints uiHints,
    required List<RiasecV2Question> questions,
  }) = _RiasecV2Quiz;

  factory RiasecV2Quiz.fromJson(Map<String, dynamic> json) =>
      _$RiasecV2QuizFromJson(json);
}
