// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'riasec_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiasecProfileImpl _$$RiasecProfileImplFromJson(Map<String, dynamic> json) =>
    _$RiasecProfileImpl(
      realistic: (json['realistic'] as num?)?.toDouble() ?? 0.0,
      investigative: (json['investigative'] as num?)?.toDouble() ?? 0.0,
      artistic: (json['artistic'] as num?)?.toDouble() ?? 0.0,
      social: (json['social'] as num?)?.toDouble() ?? 0.0,
      enterprising: (json['enterprising'] as num?)?.toDouble() ?? 0.0,
      conventional: (json['conventional'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$RiasecProfileImplToJson(_$RiasecProfileImpl instance) =>
    <String, dynamic>{
      'realistic': instance.realistic,
      'investigative': instance.investigative,
      'artistic': instance.artistic,
      'social': instance.social,
      'enterprising': instance.enterprising,
      'conventional': instance.conventional,
    };
