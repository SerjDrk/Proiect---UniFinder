import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unifinder/domain/models/program.dart';

part 'university.freezed.dart';
part 'university.g.dart';

@freezed
class Faculty with _$Faculty {
  const factory Faculty({
    required String id,
    required String name,
  }) = _Faculty;

  factory Faculty.fromJson(Map<String, dynamic> json) => _$FacultyFromJson(json);
}

@freezed
class University with _$University {
  const factory University({
    required String id,
    required String name,
    String? website,
    required String address,
    required String description,
    String? admissionGuideId,
    @Default(<Faculty>[]) List<Faculty> faculties,
    @Default(<Program>[]) List<Program> programs,
  }) = _University;

  factory University.fromJson(Map<String, dynamic> json) => _$UniversityFromJson(json);
}
