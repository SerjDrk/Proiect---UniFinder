// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admission_guide.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdmissionGuide _$AdmissionGuideFromJson(Map<String, dynamic> json) {
  return _AdmissionGuide.fromJson(json);
}

/// @nodoc
mixin _$AdmissionGuide {
  String? get universityId => throw _privateConstructorUsedError;
  List<String> get steps => throw _privateConstructorUsedError;
  List<String> get documents => throw _privateConstructorUsedError;
  List<GuideEntry> get calendar => throw _privateConstructorUsedError;
  String? get applyLink => throw _privateConstructorUsedError;

  /// Serializes this AdmissionGuide to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdmissionGuide
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdmissionGuideCopyWith<AdmissionGuide> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdmissionGuideCopyWith<$Res> {
  factory $AdmissionGuideCopyWith(
    AdmissionGuide value,
    $Res Function(AdmissionGuide) then,
  ) = _$AdmissionGuideCopyWithImpl<$Res, AdmissionGuide>;
  @useResult
  $Res call({
    String? universityId,
    List<String> steps,
    List<String> documents,
    List<GuideEntry> calendar,
    String? applyLink,
  });
}

/// @nodoc
class _$AdmissionGuideCopyWithImpl<$Res, $Val extends AdmissionGuide>
    implements $AdmissionGuideCopyWith<$Res> {
  _$AdmissionGuideCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdmissionGuide
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? universityId = freezed,
    Object? steps = null,
    Object? documents = null,
    Object? calendar = null,
    Object? applyLink = freezed,
  }) {
    return _then(
      _value.copyWith(
            universityId: freezed == universityId
                ? _value.universityId
                : universityId // ignore: cast_nullable_to_non_nullable
                      as String?,
            steps: null == steps
                ? _value.steps
                : steps // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            calendar: null == calendar
                ? _value.calendar
                : calendar // ignore: cast_nullable_to_non_nullable
                      as List<GuideEntry>,
            applyLink: freezed == applyLink
                ? _value.applyLink
                : applyLink // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdmissionGuideImplCopyWith<$Res>
    implements $AdmissionGuideCopyWith<$Res> {
  factory _$$AdmissionGuideImplCopyWith(
    _$AdmissionGuideImpl value,
    $Res Function(_$AdmissionGuideImpl) then,
  ) = __$$AdmissionGuideImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? universityId,
    List<String> steps,
    List<String> documents,
    List<GuideEntry> calendar,
    String? applyLink,
  });
}

/// @nodoc
class __$$AdmissionGuideImplCopyWithImpl<$Res>
    extends _$AdmissionGuideCopyWithImpl<$Res, _$AdmissionGuideImpl>
    implements _$$AdmissionGuideImplCopyWith<$Res> {
  __$$AdmissionGuideImplCopyWithImpl(
    _$AdmissionGuideImpl _value,
    $Res Function(_$AdmissionGuideImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdmissionGuide
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? universityId = freezed,
    Object? steps = null,
    Object? documents = null,
    Object? calendar = null,
    Object? applyLink = freezed,
  }) {
    return _then(
      _$AdmissionGuideImpl(
        universityId: freezed == universityId
            ? _value.universityId
            : universityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        steps: null == steps
            ? _value._steps
            : steps // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        calendar: null == calendar
            ? _value._calendar
            : calendar // ignore: cast_nullable_to_non_nullable
                  as List<GuideEntry>,
        applyLink: freezed == applyLink
            ? _value.applyLink
            : applyLink // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdmissionGuideImpl implements _AdmissionGuide {
  const _$AdmissionGuideImpl({
    this.universityId,
    final List<String> steps = const <String>[],
    final List<String> documents = const <String>[],
    final List<GuideEntry> calendar = const <GuideEntry>[],
    this.applyLink,
  }) : _steps = steps,
       _documents = documents,
       _calendar = calendar;

  factory _$AdmissionGuideImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdmissionGuideImplFromJson(json);

  @override
  final String? universityId;
  final List<String> _steps;
  @override
  @JsonKey()
  List<String> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

  final List<String> _documents;
  @override
  @JsonKey()
  List<String> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  final List<GuideEntry> _calendar;
  @override
  @JsonKey()
  List<GuideEntry> get calendar {
    if (_calendar is EqualUnmodifiableListView) return _calendar;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_calendar);
  }

  @override
  final String? applyLink;

  @override
  String toString() {
    return 'AdmissionGuide(universityId: $universityId, steps: $steps, documents: $documents, calendar: $calendar, applyLink: $applyLink)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdmissionGuideImpl &&
            (identical(other.universityId, universityId) ||
                other.universityId == universityId) &&
            const DeepCollectionEquality().equals(other._steps, _steps) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ) &&
            const DeepCollectionEquality().equals(other._calendar, _calendar) &&
            (identical(other.applyLink, applyLink) ||
                other.applyLink == applyLink));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    universityId,
    const DeepCollectionEquality().hash(_steps),
    const DeepCollectionEquality().hash(_documents),
    const DeepCollectionEquality().hash(_calendar),
    applyLink,
  );

  /// Create a copy of AdmissionGuide
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdmissionGuideImplCopyWith<_$AdmissionGuideImpl> get copyWith =>
      __$$AdmissionGuideImplCopyWithImpl<_$AdmissionGuideImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdmissionGuideImplToJson(this);
  }
}

abstract class _AdmissionGuide implements AdmissionGuide {
  const factory _AdmissionGuide({
    final String? universityId,
    final List<String> steps,
    final List<String> documents,
    final List<GuideEntry> calendar,
    final String? applyLink,
  }) = _$AdmissionGuideImpl;

  factory _AdmissionGuide.fromJson(Map<String, dynamic> json) =
      _$AdmissionGuideImpl.fromJson;

  @override
  String? get universityId;
  @override
  List<String> get steps;
  @override
  List<String> get documents;
  @override
  List<GuideEntry> get calendar;
  @override
  String? get applyLink;

  /// Create a copy of AdmissionGuide
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdmissionGuideImplCopyWith<_$AdmissionGuideImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GuideEntry _$GuideEntryFromJson(Map<String, dynamic> json) {
  return _GuideEntry.fromJson(json);
}

/// @nodoc
mixin _$GuideEntry {
  String get label => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;

  /// Serializes this GuideEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GuideEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GuideEntryCopyWith<GuideEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GuideEntryCopyWith<$Res> {
  factory $GuideEntryCopyWith(
    GuideEntry value,
    $Res Function(GuideEntry) then,
  ) = _$GuideEntryCopyWithImpl<$Res, GuideEntry>;
  @useResult
  $Res call({String label, String date});
}

/// @nodoc
class _$GuideEntryCopyWithImpl<$Res, $Val extends GuideEntry>
    implements $GuideEntryCopyWith<$Res> {
  _$GuideEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GuideEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? date = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GuideEntryImplCopyWith<$Res>
    implements $GuideEntryCopyWith<$Res> {
  factory _$$GuideEntryImplCopyWith(
    _$GuideEntryImpl value,
    $Res Function(_$GuideEntryImpl) then,
  ) = __$$GuideEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String date});
}

/// @nodoc
class __$$GuideEntryImplCopyWithImpl<$Res>
    extends _$GuideEntryCopyWithImpl<$Res, _$GuideEntryImpl>
    implements _$$GuideEntryImplCopyWith<$Res> {
  __$$GuideEntryImplCopyWithImpl(
    _$GuideEntryImpl _value,
    $Res Function(_$GuideEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GuideEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? date = null}) {
    return _then(
      _$GuideEntryImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GuideEntryImpl implements _GuideEntry {
  const _$GuideEntryImpl({required this.label, required this.date});

  factory _$GuideEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GuideEntryImplFromJson(json);

  @override
  final String label;
  @override
  final String date;

  @override
  String toString() {
    return 'GuideEntry(label: $label, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GuideEntryImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, date);

  /// Create a copy of GuideEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GuideEntryImplCopyWith<_$GuideEntryImpl> get copyWith =>
      __$$GuideEntryImplCopyWithImpl<_$GuideEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GuideEntryImplToJson(this);
  }
}

abstract class _GuideEntry implements GuideEntry {
  const factory _GuideEntry({
    required final String label,
    required final String date,
  }) = _$GuideEntryImpl;

  factory _GuideEntry.fromJson(Map<String, dynamic> json) =
      _$GuideEntryImpl.fromJson;

  @override
  String get label;
  @override
  String get date;

  /// Create a copy of GuideEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GuideEntryImplCopyWith<_$GuideEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
