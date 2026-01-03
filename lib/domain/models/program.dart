import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';

part 'program.freezed.dart';
part 'program.g.dart';

@freezed
class Program with _$Program {
  const factory Program({
    required String id,
    required String name,
    required String universityId,
    required String facultyId,
    String? website,
    required String description,
    required String language,
    required String duration,
    required String form,
    String? tuition,
    @Default(<String>[]) List<String> admissionRequirements,
    @Default(<String>[]) List<String> admissionSteps,
    String? applicationLink,
    @Default(<String>[]) List<String> positives,
    @Default(<String>[]) List<String> negatives,
    @RiasecProfileConverter() required RiasecProfile riasec,
  }) = _Program;

  factory Program.fromJson(Map<String, dynamic> json) => _$ProgramFromJson(json);
}
