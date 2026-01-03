// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admission_guide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdmissionGuideImpl _$$AdmissionGuideImplFromJson(Map<String, dynamic> json) =>
    _$AdmissionGuideImpl(
      universityId: json['universityId'] as String?,
      steps:
          (json['steps'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      documents:
          (json['documents'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      calendar:
          (json['calendar'] as List<dynamic>?)
              ?.map((e) => GuideEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <GuideEntry>[],
      applyLink: json['applyLink'] as String?,
    );

Map<String, dynamic> _$$AdmissionGuideImplToJson(
  _$AdmissionGuideImpl instance,
) => <String, dynamic>{
  'universityId': instance.universityId,
  'steps': instance.steps,
  'documents': instance.documents,
  'calendar': instance.calendar,
  'applyLink': instance.applyLink,
};

_$GuideEntryImpl _$$GuideEntryImplFromJson(Map<String, dynamic> json) =>
    _$GuideEntryImpl(
      label: json['label'] as String,
      date: json['date'] as String,
    );

Map<String, dynamic> _$$GuideEntryImplToJson(_$GuideEntryImpl instance) =>
    <String, dynamic>{'label': instance.label, 'date': instance.date};
