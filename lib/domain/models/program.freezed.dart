// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Program _$ProgramFromJson(Map<String, dynamic> json) {
  return _Program.fromJson(json);
}

/// @nodoc
mixin _$Program {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get universityId => throw _privateConstructorUsedError;
  String get facultyId => throw _privateConstructorUsedError;
  String? get website => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  String get duration => throw _privateConstructorUsedError;
  String get form => throw _privateConstructorUsedError;
  String? get tuition => throw _privateConstructorUsedError;
  List<String> get admissionRequirements => throw _privateConstructorUsedError;
  List<String> get admissionSteps => throw _privateConstructorUsedError;
  String? get applicationLink => throw _privateConstructorUsedError;
  List<String> get positives => throw _privateConstructorUsedError;
  List<String> get negatives => throw _privateConstructorUsedError;
  @RiasecProfileConverter()
  RiasecProfile get riasec => throw _privateConstructorUsedError;

  /// Serializes this Program to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Program
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProgramCopyWith<Program> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgramCopyWith<$Res> {
  factory $ProgramCopyWith(Program value, $Res Function(Program) then) =
      _$ProgramCopyWithImpl<$Res, Program>;
  @useResult
  $Res call({
    String id,
    String name,
    String universityId,
    String facultyId,
    String? website,
    String description,
    String language,
    String duration,
    String form,
    String? tuition,
    List<String> admissionRequirements,
    List<String> admissionSteps,
    String? applicationLink,
    List<String> positives,
    List<String> negatives,
    @RiasecProfileConverter() RiasecProfile riasec,
  });

  $RiasecProfileCopyWith<$Res> get riasec;
}

/// @nodoc
class _$ProgramCopyWithImpl<$Res, $Val extends Program>
    implements $ProgramCopyWith<$Res> {
  _$ProgramCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Program
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? universityId = null,
    Object? facultyId = null,
    Object? website = freezed,
    Object? description = null,
    Object? language = null,
    Object? duration = null,
    Object? form = null,
    Object? tuition = freezed,
    Object? admissionRequirements = null,
    Object? admissionSteps = null,
    Object? applicationLink = freezed,
    Object? positives = null,
    Object? negatives = null,
    Object? riasec = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            universityId: null == universityId
                ? _value.universityId
                : universityId // ignore: cast_nullable_to_non_nullable
                      as String,
            facultyId: null == facultyId
                ? _value.facultyId
                : facultyId // ignore: cast_nullable_to_non_nullable
                      as String,
            website: freezed == website
                ? _value.website
                : website // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as String,
            form: null == form
                ? _value.form
                : form // ignore: cast_nullable_to_non_nullable
                      as String,
            tuition: freezed == tuition
                ? _value.tuition
                : tuition // ignore: cast_nullable_to_non_nullable
                      as String?,
            admissionRequirements: null == admissionRequirements
                ? _value.admissionRequirements
                : admissionRequirements // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            admissionSteps: null == admissionSteps
                ? _value.admissionSteps
                : admissionSteps // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            applicationLink: freezed == applicationLink
                ? _value.applicationLink
                : applicationLink // ignore: cast_nullable_to_non_nullable
                      as String?,
            positives: null == positives
                ? _value.positives
                : positives // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            negatives: null == negatives
                ? _value.negatives
                : negatives // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            riasec: null == riasec
                ? _value.riasec
                : riasec // ignore: cast_nullable_to_non_nullable
                      as RiasecProfile,
          )
          as $Val,
    );
  }

  /// Create a copy of Program
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecProfileCopyWith<$Res> get riasec {
    return $RiasecProfileCopyWith<$Res>(_value.riasec, (value) {
      return _then(_value.copyWith(riasec: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProgramImplCopyWith<$Res> implements $ProgramCopyWith<$Res> {
  factory _$$ProgramImplCopyWith(
    _$ProgramImpl value,
    $Res Function(_$ProgramImpl) then,
  ) = __$$ProgramImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String universityId,
    String facultyId,
    String? website,
    String description,
    String language,
    String duration,
    String form,
    String? tuition,
    List<String> admissionRequirements,
    List<String> admissionSteps,
    String? applicationLink,
    List<String> positives,
    List<String> negatives,
    @RiasecProfileConverter() RiasecProfile riasec,
  });

  @override
  $RiasecProfileCopyWith<$Res> get riasec;
}

/// @nodoc
class __$$ProgramImplCopyWithImpl<$Res>
    extends _$ProgramCopyWithImpl<$Res, _$ProgramImpl>
    implements _$$ProgramImplCopyWith<$Res> {
  __$$ProgramImplCopyWithImpl(
    _$ProgramImpl _value,
    $Res Function(_$ProgramImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Program
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? universityId = null,
    Object? facultyId = null,
    Object? website = freezed,
    Object? description = null,
    Object? language = null,
    Object? duration = null,
    Object? form = null,
    Object? tuition = freezed,
    Object? admissionRequirements = null,
    Object? admissionSteps = null,
    Object? applicationLink = freezed,
    Object? positives = null,
    Object? negatives = null,
    Object? riasec = null,
  }) {
    return _then(
      _$ProgramImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        universityId: null == universityId
            ? _value.universityId
            : universityId // ignore: cast_nullable_to_non_nullable
                  as String,
        facultyId: null == facultyId
            ? _value.facultyId
            : facultyId // ignore: cast_nullable_to_non_nullable
                  as String,
        website: freezed == website
            ? _value.website
            : website // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        form: null == form
            ? _value.form
            : form // ignore: cast_nullable_to_non_nullable
                  as String,
        tuition: freezed == tuition
            ? _value.tuition
            : tuition // ignore: cast_nullable_to_non_nullable
                  as String?,
        admissionRequirements: null == admissionRequirements
            ? _value._admissionRequirements
            : admissionRequirements // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        admissionSteps: null == admissionSteps
            ? _value._admissionSteps
            : admissionSteps // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        applicationLink: freezed == applicationLink
            ? _value.applicationLink
            : applicationLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        positives: null == positives
            ? _value._positives
            : positives // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        negatives: null == negatives
            ? _value._negatives
            : negatives // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        riasec: null == riasec
            ? _value.riasec
            : riasec // ignore: cast_nullable_to_non_nullable
                  as RiasecProfile,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgramImpl implements _Program {
  const _$ProgramImpl({
    required this.id,
    required this.name,
    required this.universityId,
    required this.facultyId,
    this.website,
    required this.description,
    required this.language,
    required this.duration,
    required this.form,
    this.tuition,
    final List<String> admissionRequirements = const <String>[],
    final List<String> admissionSteps = const <String>[],
    this.applicationLink,
    final List<String> positives = const <String>[],
    final List<String> negatives = const <String>[],
    @RiasecProfileConverter() required this.riasec,
  }) : _admissionRequirements = admissionRequirements,
       _admissionSteps = admissionSteps,
       _positives = positives,
       _negatives = negatives;

  factory _$ProgramImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgramImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String universityId;
  @override
  final String facultyId;
  @override
  final String? website;
  @override
  final String description;
  @override
  final String language;
  @override
  final String duration;
  @override
  final String form;
  @override
  final String? tuition;
  final List<String> _admissionRequirements;
  @override
  @JsonKey()
  List<String> get admissionRequirements {
    if (_admissionRequirements is EqualUnmodifiableListView)
      return _admissionRequirements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_admissionRequirements);
  }

  final List<String> _admissionSteps;
  @override
  @JsonKey()
  List<String> get admissionSteps {
    if (_admissionSteps is EqualUnmodifiableListView) return _admissionSteps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_admissionSteps);
  }

  @override
  final String? applicationLink;
  final List<String> _positives;
  @override
  @JsonKey()
  List<String> get positives {
    if (_positives is EqualUnmodifiableListView) return _positives;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_positives);
  }

  final List<String> _negatives;
  @override
  @JsonKey()
  List<String> get negatives {
    if (_negatives is EqualUnmodifiableListView) return _negatives;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_negatives);
  }

  @override
  @RiasecProfileConverter()
  final RiasecProfile riasec;

  @override
  String toString() {
    return 'Program(id: $id, name: $name, universityId: $universityId, facultyId: $facultyId, website: $website, description: $description, language: $language, duration: $duration, form: $form, tuition: $tuition, admissionRequirements: $admissionRequirements, admissionSteps: $admissionSteps, applicationLink: $applicationLink, positives: $positives, negatives: $negatives, riasec: $riasec)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgramImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.universityId, universityId) ||
                other.universityId == universityId) &&
            (identical(other.facultyId, facultyId) ||
                other.facultyId == facultyId) &&
            (identical(other.website, website) || other.website == website) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.form, form) || other.form == form) &&
            (identical(other.tuition, tuition) || other.tuition == tuition) &&
            const DeepCollectionEquality().equals(
              other._admissionRequirements,
              _admissionRequirements,
            ) &&
            const DeepCollectionEquality().equals(
              other._admissionSteps,
              _admissionSteps,
            ) &&
            (identical(other.applicationLink, applicationLink) ||
                other.applicationLink == applicationLink) &&
            const DeepCollectionEquality().equals(
              other._positives,
              _positives,
            ) &&
            const DeepCollectionEquality().equals(
              other._negatives,
              _negatives,
            ) &&
            (identical(other.riasec, riasec) || other.riasec == riasec));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    universityId,
    facultyId,
    website,
    description,
    language,
    duration,
    form,
    tuition,
    const DeepCollectionEquality().hash(_admissionRequirements),
    const DeepCollectionEquality().hash(_admissionSteps),
    applicationLink,
    const DeepCollectionEquality().hash(_positives),
    const DeepCollectionEquality().hash(_negatives),
    riasec,
  );

  /// Create a copy of Program
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgramImplCopyWith<_$ProgramImpl> get copyWith =>
      __$$ProgramImplCopyWithImpl<_$ProgramImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgramImplToJson(this);
  }
}

abstract class _Program implements Program {
  const factory _Program({
    required final String id,
    required final String name,
    required final String universityId,
    required final String facultyId,
    final String? website,
    required final String description,
    required final String language,
    required final String duration,
    required final String form,
    final String? tuition,
    final List<String> admissionRequirements,
    final List<String> admissionSteps,
    final String? applicationLink,
    final List<String> positives,
    final List<String> negatives,
    @RiasecProfileConverter() required final RiasecProfile riasec,
  }) = _$ProgramImpl;

  factory _Program.fromJson(Map<String, dynamic> json) = _$ProgramImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get universityId;
  @override
  String get facultyId;
  @override
  String? get website;
  @override
  String get description;
  @override
  String get language;
  @override
  String get duration;
  @override
  String get form;
  @override
  String? get tuition;
  @override
  List<String> get admissionRequirements;
  @override
  List<String> get admissionSteps;
  @override
  String? get applicationLink;
  @override
  List<String> get positives;
  @override
  List<String> get negatives;
  @override
  @RiasecProfileConverter()
  RiasecProfile get riasec;

  /// Create a copy of Program
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProgramImplCopyWith<_$ProgramImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
