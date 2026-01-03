// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionOptionImpl _$$QuestionOptionImplFromJson(Map<String, dynamic> json) =>
    _$QuestionOptionImpl(
      label: json['label'] as String,
      dimension: json['dimension'] as String? ?? '',
      weight: (json['weight'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$$QuestionOptionImplToJson(
  _$QuestionOptionImpl instance,
) => <String, dynamic>{
  'label': instance.label,
  'dimension': instance.dimension,
  'weight': instance.weight,
};

_$QuestionImpl _$$QuestionImplFromJson(Map<String, dynamic> json) =>
    _$QuestionImpl(
      id: json['id'] as String,
      text: json['text'] as String,
      type:
          $enumDecodeNullable(_$QuestionTypeEnumMap, json['type']) ??
          QuestionType.likert,
      dimension: json['dimension'] as String?,
      weight: (json['weight'] as num?)?.toDouble() ?? 1.0,
      options:
          (json['options'] as List<dynamic>?)
              ?.map((e) => QuestionOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <QuestionOption>[],
    );

Map<String, dynamic> _$$QuestionImplToJson(_$QuestionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'type': _$QuestionTypeEnumMap[instance.type]!,
      'dimension': instance.dimension,
      'weight': instance.weight,
      'options': instance.options,
    };

const _$QuestionTypeEnumMap = {
  QuestionType.likert: 'likert',
  QuestionType.multi: 'multi',
  QuestionType.binary: 'binary',
};
