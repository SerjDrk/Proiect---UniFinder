// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAnswerImpl _$$UserAnswerImplFromJson(Map<String, dynamic> json) =>
    _$UserAnswerImpl(
      questionId: json['questionId'] as String,
      selectedOption: json['selectedOption'] as String?,
      value: (json['value'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$UserAnswerImplToJson(_$UserAnswerImpl instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'selectedOption': instance.selectedOption,
      'value': instance.value,
    };

_$TestResultImpl _$$TestResultImplFromJson(Map<String, dynamic> json) =>
    _$TestResultImpl(
      id: json['id'] as String,
      scores: const RiasecProfileConverter().fromJson(
        json['scores'] as Map<String, dynamic>,
      ),
      code: json['code'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      answers:
          (json['answers'] as List<dynamic>?)
              ?.map((e) => UserAnswer.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <UserAnswer>[],
    );

Map<String, dynamic> _$$TestResultImplToJson(_$TestResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'scores': const RiasecProfileConverter().toJson(instance.scores),
      'code': instance.code,
      'createdAt': instance.createdAt.toIso8601String(),
      'answers': instance.answers,
    };
