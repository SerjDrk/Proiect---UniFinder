import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'riasec_profile.freezed.dart';
part 'riasec_profile.g.dart';

class RiasecProfileConverter implements JsonConverter<RiasecProfile, Map<String, dynamic>> {
  const RiasecProfileConverter();

  @override
  RiasecProfile fromJson(Map<String, dynamic> json) => RiasecProfile.fromMap(json.map((k, v) => MapEntry(k, (v as num).toDouble())));

  @override
  Map<String, dynamic> toJson(RiasecProfile object) => object.toShortMap();
}

@freezed
class RiasecProfile with _$RiasecProfile {
  const RiasecProfile._();

  const factory RiasecProfile({
    @Default(0.0) double realistic,
    @Default(0.0) double investigative,
    @Default(0.0) double artistic,
    @Default(0.0) double social,
    @Default(0.0) double enterprising,
    @Default(0.0) double conventional,
  }) = _RiasecProfile;

  factory RiasecProfile.fromJson(Map<String, dynamic> json) => _$RiasecProfileFromJson(json);

  factory RiasecProfile.fromMap(Map<String, double> values) => RiasecProfile(
        realistic: values['R'] ?? 0,
        investigative: values['I'] ?? 0,
        artistic: values['A'] ?? 0,
        social: values['S'] ?? 0,
        enterprising: values['E'] ?? 0,
        conventional: values['C'] ?? 0,
      );

  Map<String, double> toShortMap() => {
        'R': realistic,
        'I': investigative,
        'A': artistic,
        'S': social,
        'E': enterprising,
        'C': conventional,
      };

  RiasecProfile normalized() {
    final maxValue = [
      realistic,
      investigative,
      artistic,
      social,
      enterprising,
      conventional,
    ].reduce((a, b) => a > b ? a : b);
    if (maxValue == 0) return this;
    return RiasecProfile(
      realistic: realistic / maxValue,
      investigative: investigative / maxValue,
      artistic: artistic / maxValue,
      social: social / maxValue,
      enterprising: enterprising / maxValue,
      conventional: conventional / maxValue,
    );
  }

  RiasecProfile add(RiasecProfile other) => RiasecProfile(
        realistic: realistic + other.realistic,
        investigative: investigative + other.investigative,
        artistic: artistic + other.artistic,
        social: social + other.social,
        enterprising: enterprising + other.enterprising,
        conventional: conventional + other.conventional,
      );

  double magnitude() => sqrt(realistic * realistic +
      investigative * investigative +
      artistic * artistic +
      social * social +
      enterprising * enterprising +
      conventional * conventional);

  double dot(RiasecProfile other) =>
      realistic * other.realistic +
      investigative * other.investigative +
      artistic * other.artistic +
      social * other.social +
      enterprising * other.enterprising +
      conventional * other.conventional;

  String topCode({int letters = 3}) {
    final entries = toShortMap().entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(letters).map((e) => e.key).join();
  }
}
