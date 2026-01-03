// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'riasec_v2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiasecV2MetaImpl _$$RiasecV2MetaImplFromJson(Map<String, dynamic> json) =>
    _$RiasecV2MetaImpl(
      schemaVersion: json['schema_version'] as String,
      generatedAt: json['generated_at'] as String,
      quizId: json['quiz_id'] as String,
      title: json['title'] as String,
      language: json['language'] as String,
      estimatedMinutes: (json['estimated_minutes'] as num).toInt(),
      scoring: RiasecV2Scoring.fromJson(
        json['scoring'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$$RiasecV2MetaImplToJson(_$RiasecV2MetaImpl instance) =>
    <String, dynamic>{
      'schema_version': instance.schemaVersion,
      'generated_at': instance.generatedAt,
      'quiz_id': instance.quizId,
      'title': instance.title,
      'language': instance.language,
      'estimated_minutes': instance.estimatedMinutes,
      'scoring': instance.scoring,
    };

_$RiasecV2ScoringImpl _$$RiasecV2ScoringImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2ScoringImpl(
  dimensions: (json['dimensions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  method: json['method'] as String,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$RiasecV2ScoringImplToJson(
  _$RiasecV2ScoringImpl instance,
) => <String, dynamic>{
  'dimensions': instance.dimensions,
  'method': instance.method,
  'notes': instance.notes,
};

_$RiasecV2DimensionImpl _$$RiasecV2DimensionImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2DimensionImpl(
  code: json['code'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$$RiasecV2DimensionImplToJson(
  _$RiasecV2DimensionImpl instance,
) => <String, dynamic>{'code': instance.code, 'name': instance.name};

_$RiasecV2UiHintsImpl _$$RiasecV2UiHintsImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2UiHintsImpl(
  questionCardStyle: json['question_card_style'] as String,
  answerStyle: json['answer_style'] as String,
  microcopy: RiasecV2Microcopy.fromJson(
    json['microcopy'] as Map<String, dynamic>,
  ),
  checkpointsEvery: (json['checkpoints_every'] as num).toInt(),
);

Map<String, dynamic> _$$RiasecV2UiHintsImplToJson(
  _$RiasecV2UiHintsImpl instance,
) => <String, dynamic>{
  'question_card_style': instance.questionCardStyle,
  'answer_style': instance.answerStyle,
  'microcopy': instance.microcopy,
  'checkpoints_every': instance.checkpointsEvery,
};

_$RiasecV2MicrocopyImpl _$$RiasecV2MicrocopyImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2MicrocopyImpl(
  nextDisabled: json['next_disabled'] as String,
  checkpointTitle: json['checkpoint_title'] as String,
  checkpointSubtitle: json['checkpoint_subtitle'] as String,
);

Map<String, dynamic> _$$RiasecV2MicrocopyImplToJson(
  _$RiasecV2MicrocopyImpl instance,
) => <String, dynamic>{
  'next_disabled': instance.nextDisabled,
  'checkpoint_title': instance.checkpointTitle,
  'checkpoint_subtitle': instance.checkpointSubtitle,
};

_$RiasecV2QuestionImpl _$$RiasecV2QuestionImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2QuestionImpl(
  id: json['id'] as String,
  type: $enumDecode(_$RiasecV2QuestionTypeEnumMap, json['type']),
  body: json['body'] as String,
  weight: (json['weight'] as num).toDouble(),
  left: json['left'] == null
      ? null
      : RiasecV2ForcedPair.fromJson(json['left'] as Map<String, dynamic>),
  right: json['right'] == null
      ? null
      : RiasecV2ForcedPair.fromJson(json['right'] as Map<String, dynamic>),
  options: (json['options'] as List<dynamic>?)
      ?.map((e) => RiasecV2Option.fromJson(e as Map<String, dynamic>))
      .toList(),
  scale: (json['scale'] as List<dynamic>?)
      ?.map((e) => RiasecV2ScaleValue.fromJson(e as Map<String, dynamic>))
      .toList(),
  weightsByValue: (json['weights_by_value'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(
      k,
      (e as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    ),
  ),
);

Map<String, dynamic> _$$RiasecV2QuestionImplToJson(
  _$RiasecV2QuestionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': _$RiasecV2QuestionTypeEnumMap[instance.type]!,
  'body': instance.body,
  'weight': instance.weight,
  'left': instance.left,
  'right': instance.right,
  'options': instance.options,
  'scale': instance.scale,
  'weights_by_value': instance.weightsByValue,
};

const _$RiasecV2QuestionTypeEnumMap = {
  RiasecV2QuestionType.forcedPair: 'forced_pair',
  RiasecV2QuestionType.singleChoice: 'single_choice',
  RiasecV2QuestionType.likertDiscrete: 'likert_discrete',
};

_$RiasecV2ForcedPairImpl _$$RiasecV2ForcedPairImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2ForcedPairImpl(
  label: json['label'] as String,
  weights: (json['weights'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
);

Map<String, dynamic> _$$RiasecV2ForcedPairImplToJson(
  _$RiasecV2ForcedPairImpl instance,
) => <String, dynamic>{'label': instance.label, 'weights': instance.weights};

_$RiasecV2OptionImpl _$$RiasecV2OptionImplFromJson(Map<String, dynamic> json) =>
    _$RiasecV2OptionImpl(
      id: json['id'] as String,
      label: json['label'] as String,
      weights: (json['weights'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$$RiasecV2OptionImplToJson(
  _$RiasecV2OptionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'weights': instance.weights,
};

_$RiasecV2ScaleValueImpl _$$RiasecV2ScaleValueImplFromJson(
  Map<String, dynamic> json,
) => _$RiasecV2ScaleValueImpl(
  value: (json['value'] as num).toInt(),
  label: json['label'] as String,
);

Map<String, dynamic> _$$RiasecV2ScaleValueImplToJson(
  _$RiasecV2ScaleValueImpl instance,
) => <String, dynamic>{'value': instance.value, 'label': instance.label};

_$RiasecV2QuizImpl _$$RiasecV2QuizImplFromJson(Map<String, dynamic> json) =>
    _$RiasecV2QuizImpl(
      meta: RiasecV2Meta.fromJson(json['meta'] as Map<String, dynamic>),
      dimensions: (json['dimensions'] as List<dynamic>)
          .map((e) => RiasecV2Dimension.fromJson(e as Map<String, dynamic>))
          .toList(),
      uiHints: RiasecV2UiHints.fromJson(
        json['ui_hints'] as Map<String, dynamic>,
      ),
      questions: (json['questions'] as List<dynamic>)
          .map((e) => RiasecV2Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RiasecV2QuizImplToJson(_$RiasecV2QuizImpl instance) =>
    <String, dynamic>{
      'meta': instance.meta,
      'dimensions': instance.dimensions,
      'ui_hints': instance.uiHints,
      'questions': instance.questions,
    };
