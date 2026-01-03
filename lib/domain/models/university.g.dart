// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'university.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FacultyImpl _$$FacultyImplFromJson(Map<String, dynamic> json) =>
    _$FacultyImpl(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$$FacultyImplToJson(_$FacultyImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$UniversityImpl _$$UniversityImplFromJson(Map<String, dynamic> json) =>
    _$UniversityImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      website: json['website'] as String?,
      address: json['address'] as String,
      description: json['description'] as String,
      admissionGuideId: json['admissionGuideId'] as String?,
      faculties:
          (json['faculties'] as List<dynamic>?)
              ?.map((e) => Faculty.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Faculty>[],
      programs:
          (json['programs'] as List<dynamic>?)
              ?.map((e) => Program.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Program>[],
    );

Map<String, dynamic> _$$UniversityImplToJson(_$UniversityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'website': instance.website,
      'address': instance.address,
      'description': instance.description,
      'admissionGuideId': instance.admissionGuideId,
      'faculties': instance.faculties,
      'programs': instance.programs,
    };
