import 'package:freezed_annotation/freezed_annotation.dart';

part 'admission_guide.freezed.dart';
part 'admission_guide.g.dart';

@freezed
class AdmissionGuide with _$AdmissionGuide {
  const factory AdmissionGuide({
    String? universityId,
    @Default(<String>[]) List<String> steps,
    @Default(<String>[]) List<String> documents,
    @Default(<GuideEntry>[]) List<GuideEntry> calendar,
    String? applyLink,
  }) = _AdmissionGuide;

  factory AdmissionGuide.fromJson(Map<String, dynamic> json) => _$AdmissionGuideFromJson(json);
}

@freezed
class GuideEntry with _$GuideEntry {
  const factory GuideEntry({
    required String label,
    required String date,
  }) = _GuideEntry;

  factory GuideEntry.fromJson(Map<String, dynamic> json) => _$GuideEntryFromJson(json);
}
