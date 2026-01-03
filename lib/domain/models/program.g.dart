// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgramImpl _$$ProgramImplFromJson(
  Map<String, dynamic> json,
) => _$ProgramImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  universityId: json['universityId'] as String,
  facultyId: json['facultyId'] as String,
  website: json['website'] as String?,
  description: json['description'] as String,
  language: json['language'] as String,
  duration: json['duration'] as String,
  form: json['form'] as String,
  tuition: json['tuition'] as String?,
  admissionRequirements:
      (json['admissionRequirements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  admissionSteps:
      (json['admissionSteps'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  applicationLink: json['applicationLink'] as String?,
  positives:
      (json['positives'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  negatives:
      (json['negatives'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  riasec: const RiasecProfileConverter().fromJson(
    json['riasec'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$$ProgramImplToJson(_$ProgramImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'universityId': instance.universityId,
      'facultyId': instance.facultyId,
      'website': instance.website,
      'description': instance.description,
      'language': instance.language,
      'duration': instance.duration,
      'form': instance.form,
      'tuition': instance.tuition,
      'admissionRequirements': instance.admissionRequirements,
      'admissionSteps': instance.admissionSteps,
      'applicationLink': instance.applicationLink,
      'positives': instance.positives,
      'negatives': instance.negatives,
      'riasec': const RiasecProfileConverter().toJson(instance.riasec),
    };
