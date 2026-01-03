import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';

part 'test_result.freezed.dart';
part 'test_result.g.dart';

@freezed
class UserAnswer with _$UserAnswer {
  const factory UserAnswer({
    required String questionId,
    String? selectedOption,
    @Default(0.0) double value,
  }) = _UserAnswer;

  factory UserAnswer.fromJson(Map<String, dynamic> json) => _$UserAnswerFromJson(json);
}

@freezed
class TestResult with _$TestResult {
  const factory TestResult({
    required String id,
    @RiasecProfileConverter() required RiasecProfile scores,
    required String code,
    required DateTime createdAt,
    @Default(<UserAnswer>[]) List<UserAnswer> answers,
  }) = _TestResult;

  factory TestResult.fromJson(Map<String, dynamic> json) => _$TestResultFromJson(json);
}
