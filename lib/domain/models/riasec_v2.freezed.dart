// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'riasec_v2.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RiasecV2Meta _$RiasecV2MetaFromJson(Map<String, dynamic> json) {
  return _RiasecV2Meta.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Meta {
  @JsonKey(name: 'schema_version')
  String get schemaVersion => throw _privateConstructorUsedError;
  @JsonKey(name: 'generated_at')
  String get generatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'quiz_id')
  String get quizId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimated_minutes')
  int get estimatedMinutes => throw _privateConstructorUsedError;
  RiasecV2Scoring get scoring => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Meta to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2MetaCopyWith<RiasecV2Meta> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2MetaCopyWith<$Res> {
  factory $RiasecV2MetaCopyWith(
    RiasecV2Meta value,
    $Res Function(RiasecV2Meta) then,
  ) = _$RiasecV2MetaCopyWithImpl<$Res, RiasecV2Meta>;
  @useResult
  $Res call({
    @JsonKey(name: 'schema_version') String schemaVersion,
    @JsonKey(name: 'generated_at') String generatedAt,
    @JsonKey(name: 'quiz_id') String quizId,
    String title,
    String language,
    @JsonKey(name: 'estimated_minutes') int estimatedMinutes,
    RiasecV2Scoring scoring,
  });

  $RiasecV2ScoringCopyWith<$Res> get scoring;
}

/// @nodoc
class _$RiasecV2MetaCopyWithImpl<$Res, $Val extends RiasecV2Meta>
    implements $RiasecV2MetaCopyWith<$Res> {
  _$RiasecV2MetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Meta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemaVersion = null,
    Object? generatedAt = null,
    Object? quizId = null,
    Object? title = null,
    Object? language = null,
    Object? estimatedMinutes = null,
    Object? scoring = null,
  }) {
    return _then(
      _value.copyWith(
            schemaVersion: null == schemaVersion
                ? _value.schemaVersion
                : schemaVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            generatedAt: null == generatedAt
                ? _value.generatedAt
                : generatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            quizId: null == quizId
                ? _value.quizId
                : quizId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
            estimatedMinutes: null == estimatedMinutes
                ? _value.estimatedMinutes
                : estimatedMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            scoring: null == scoring
                ? _value.scoring
                : scoring // ignore: cast_nullable_to_non_nullable
                      as RiasecV2Scoring,
          )
          as $Val,
    );
  }

  /// Create a copy of RiasecV2Meta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecV2ScoringCopyWith<$Res> get scoring {
    return $RiasecV2ScoringCopyWith<$Res>(_value.scoring, (value) {
      return _then(_value.copyWith(scoring: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RiasecV2MetaImplCopyWith<$Res>
    implements $RiasecV2MetaCopyWith<$Res> {
  factory _$$RiasecV2MetaImplCopyWith(
    _$RiasecV2MetaImpl value,
    $Res Function(_$RiasecV2MetaImpl) then,
  ) = __$$RiasecV2MetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'schema_version') String schemaVersion,
    @JsonKey(name: 'generated_at') String generatedAt,
    @JsonKey(name: 'quiz_id') String quizId,
    String title,
    String language,
    @JsonKey(name: 'estimated_minutes') int estimatedMinutes,
    RiasecV2Scoring scoring,
  });

  @override
  $RiasecV2ScoringCopyWith<$Res> get scoring;
}

/// @nodoc
class __$$RiasecV2MetaImplCopyWithImpl<$Res>
    extends _$RiasecV2MetaCopyWithImpl<$Res, _$RiasecV2MetaImpl>
    implements _$$RiasecV2MetaImplCopyWith<$Res> {
  __$$RiasecV2MetaImplCopyWithImpl(
    _$RiasecV2MetaImpl _value,
    $Res Function(_$RiasecV2MetaImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Meta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemaVersion = null,
    Object? generatedAt = null,
    Object? quizId = null,
    Object? title = null,
    Object? language = null,
    Object? estimatedMinutes = null,
    Object? scoring = null,
  }) {
    return _then(
      _$RiasecV2MetaImpl(
        schemaVersion: null == schemaVersion
            ? _value.schemaVersion
            : schemaVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        generatedAt: null == generatedAt
            ? _value.generatedAt
            : generatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        quizId: null == quizId
            ? _value.quizId
            : quizId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
        estimatedMinutes: null == estimatedMinutes
            ? _value.estimatedMinutes
            : estimatedMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        scoring: null == scoring
            ? _value.scoring
            : scoring // ignore: cast_nullable_to_non_nullable
                  as RiasecV2Scoring,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2MetaImpl implements _RiasecV2Meta {
  const _$RiasecV2MetaImpl({
    @JsonKey(name: 'schema_version') required this.schemaVersion,
    @JsonKey(name: 'generated_at') required this.generatedAt,
    @JsonKey(name: 'quiz_id') required this.quizId,
    required this.title,
    required this.language,
    @JsonKey(name: 'estimated_minutes') required this.estimatedMinutes,
    required this.scoring,
  });

  factory _$RiasecV2MetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2MetaImplFromJson(json);

  @override
  @JsonKey(name: 'schema_version')
  final String schemaVersion;
  @override
  @JsonKey(name: 'generated_at')
  final String generatedAt;
  @override
  @JsonKey(name: 'quiz_id')
  final String quizId;
  @override
  final String title;
  @override
  final String language;
  @override
  @JsonKey(name: 'estimated_minutes')
  final int estimatedMinutes;
  @override
  final RiasecV2Scoring scoring;

  @override
  String toString() {
    return 'RiasecV2Meta(schemaVersion: $schemaVersion, generatedAt: $generatedAt, quizId: $quizId, title: $title, language: $language, estimatedMinutes: $estimatedMinutes, scoring: $scoring)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2MetaImpl &&
            (identical(other.schemaVersion, schemaVersion) ||
                other.schemaVersion == schemaVersion) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.quizId, quizId) || other.quizId == quizId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.scoring, scoring) || other.scoring == scoring));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    schemaVersion,
    generatedAt,
    quizId,
    title,
    language,
    estimatedMinutes,
    scoring,
  );

  /// Create a copy of RiasecV2Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2MetaImplCopyWith<_$RiasecV2MetaImpl> get copyWith =>
      __$$RiasecV2MetaImplCopyWithImpl<_$RiasecV2MetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2MetaImplToJson(this);
  }
}

abstract class _RiasecV2Meta implements RiasecV2Meta {
  const factory _RiasecV2Meta({
    @JsonKey(name: 'schema_version') required final String schemaVersion,
    @JsonKey(name: 'generated_at') required final String generatedAt,
    @JsonKey(name: 'quiz_id') required final String quizId,
    required final String title,
    required final String language,
    @JsonKey(name: 'estimated_minutes') required final int estimatedMinutes,
    required final RiasecV2Scoring scoring,
  }) = _$RiasecV2MetaImpl;

  factory _RiasecV2Meta.fromJson(Map<String, dynamic> json) =
      _$RiasecV2MetaImpl.fromJson;

  @override
  @JsonKey(name: 'schema_version')
  String get schemaVersion;
  @override
  @JsonKey(name: 'generated_at')
  String get generatedAt;
  @override
  @JsonKey(name: 'quiz_id')
  String get quizId;
  @override
  String get title;
  @override
  String get language;
  @override
  @JsonKey(name: 'estimated_minutes')
  int get estimatedMinutes;
  @override
  RiasecV2Scoring get scoring;

  /// Create a copy of RiasecV2Meta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2MetaImplCopyWith<_$RiasecV2MetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2Scoring _$RiasecV2ScoringFromJson(Map<String, dynamic> json) {
  return _RiasecV2Scoring.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Scoring {
  List<String> get dimensions => throw _privateConstructorUsedError;
  String get method => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Scoring to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Scoring
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2ScoringCopyWith<RiasecV2Scoring> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2ScoringCopyWith<$Res> {
  factory $RiasecV2ScoringCopyWith(
    RiasecV2Scoring value,
    $Res Function(RiasecV2Scoring) then,
  ) = _$RiasecV2ScoringCopyWithImpl<$Res, RiasecV2Scoring>;
  @useResult
  $Res call({List<String> dimensions, String method, String? notes});
}

/// @nodoc
class _$RiasecV2ScoringCopyWithImpl<$Res, $Val extends RiasecV2Scoring>
    implements $RiasecV2ScoringCopyWith<$Res> {
  _$RiasecV2ScoringCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Scoring
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dimensions = null,
    Object? method = null,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            dimensions: null == dimensions
                ? _value.dimensions
                : dimensions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecV2ScoringImplCopyWith<$Res>
    implements $RiasecV2ScoringCopyWith<$Res> {
  factory _$$RiasecV2ScoringImplCopyWith(
    _$RiasecV2ScoringImpl value,
    $Res Function(_$RiasecV2ScoringImpl) then,
  ) = __$$RiasecV2ScoringImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> dimensions, String method, String? notes});
}

/// @nodoc
class __$$RiasecV2ScoringImplCopyWithImpl<$Res>
    extends _$RiasecV2ScoringCopyWithImpl<$Res, _$RiasecV2ScoringImpl>
    implements _$$RiasecV2ScoringImplCopyWith<$Res> {
  __$$RiasecV2ScoringImplCopyWithImpl(
    _$RiasecV2ScoringImpl _value,
    $Res Function(_$RiasecV2ScoringImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Scoring
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dimensions = null,
    Object? method = null,
    Object? notes = freezed,
  }) {
    return _then(
      _$RiasecV2ScoringImpl(
        dimensions: null == dimensions
            ? _value._dimensions
            : dimensions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2ScoringImpl implements _RiasecV2Scoring {
  const _$RiasecV2ScoringImpl({
    required final List<String> dimensions,
    required this.method,
    this.notes,
  }) : _dimensions = dimensions;

  factory _$RiasecV2ScoringImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2ScoringImplFromJson(json);

  final List<String> _dimensions;
  @override
  List<String> get dimensions {
    if (_dimensions is EqualUnmodifiableListView) return _dimensions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dimensions);
  }

  @override
  final String method;
  @override
  final String? notes;

  @override
  String toString() {
    return 'RiasecV2Scoring(dimensions: $dimensions, method: $method, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2ScoringImpl &&
            const DeepCollectionEquality().equals(
              other._dimensions,
              _dimensions,
            ) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_dimensions),
    method,
    notes,
  );

  /// Create a copy of RiasecV2Scoring
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2ScoringImplCopyWith<_$RiasecV2ScoringImpl> get copyWith =>
      __$$RiasecV2ScoringImplCopyWithImpl<_$RiasecV2ScoringImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2ScoringImplToJson(this);
  }
}

abstract class _RiasecV2Scoring implements RiasecV2Scoring {
  const factory _RiasecV2Scoring({
    required final List<String> dimensions,
    required final String method,
    final String? notes,
  }) = _$RiasecV2ScoringImpl;

  factory _RiasecV2Scoring.fromJson(Map<String, dynamic> json) =
      _$RiasecV2ScoringImpl.fromJson;

  @override
  List<String> get dimensions;
  @override
  String get method;
  @override
  String? get notes;

  /// Create a copy of RiasecV2Scoring
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2ScoringImplCopyWith<_$RiasecV2ScoringImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2Dimension _$RiasecV2DimensionFromJson(Map<String, dynamic> json) {
  return _RiasecV2Dimension.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Dimension {
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Dimension to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Dimension
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2DimensionCopyWith<RiasecV2Dimension> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2DimensionCopyWith<$Res> {
  factory $RiasecV2DimensionCopyWith(
    RiasecV2Dimension value,
    $Res Function(RiasecV2Dimension) then,
  ) = _$RiasecV2DimensionCopyWithImpl<$Res, RiasecV2Dimension>;
  @useResult
  $Res call({String code, String name});
}

/// @nodoc
class _$RiasecV2DimensionCopyWithImpl<$Res, $Val extends RiasecV2Dimension>
    implements $RiasecV2DimensionCopyWith<$Res> {
  _$RiasecV2DimensionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Dimension
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecV2DimensionImplCopyWith<$Res>
    implements $RiasecV2DimensionCopyWith<$Res> {
  factory _$$RiasecV2DimensionImplCopyWith(
    _$RiasecV2DimensionImpl value,
    $Res Function(_$RiasecV2DimensionImpl) then,
  ) = __$$RiasecV2DimensionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String name});
}

/// @nodoc
class __$$RiasecV2DimensionImplCopyWithImpl<$Res>
    extends _$RiasecV2DimensionCopyWithImpl<$Res, _$RiasecV2DimensionImpl>
    implements _$$RiasecV2DimensionImplCopyWith<$Res> {
  __$$RiasecV2DimensionImplCopyWithImpl(
    _$RiasecV2DimensionImpl _value,
    $Res Function(_$RiasecV2DimensionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Dimension
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? name = null}) {
    return _then(
      _$RiasecV2DimensionImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2DimensionImpl implements _RiasecV2Dimension {
  const _$RiasecV2DimensionImpl({required this.code, required this.name});

  factory _$RiasecV2DimensionImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2DimensionImplFromJson(json);

  @override
  final String code;
  @override
  final String name;

  @override
  String toString() {
    return 'RiasecV2Dimension(code: $code, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2DimensionImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, name);

  /// Create a copy of RiasecV2Dimension
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2DimensionImplCopyWith<_$RiasecV2DimensionImpl> get copyWith =>
      __$$RiasecV2DimensionImplCopyWithImpl<_$RiasecV2DimensionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2DimensionImplToJson(this);
  }
}

abstract class _RiasecV2Dimension implements RiasecV2Dimension {
  const factory _RiasecV2Dimension({
    required final String code,
    required final String name,
  }) = _$RiasecV2DimensionImpl;

  factory _RiasecV2Dimension.fromJson(Map<String, dynamic> json) =
      _$RiasecV2DimensionImpl.fromJson;

  @override
  String get code;
  @override
  String get name;

  /// Create a copy of RiasecV2Dimension
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2DimensionImplCopyWith<_$RiasecV2DimensionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2UiHints _$RiasecV2UiHintsFromJson(Map<String, dynamic> json) {
  return _RiasecV2UiHints.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2UiHints {
  @JsonKey(name: 'question_card_style')
  String get questionCardStyle => throw _privateConstructorUsedError;
  @JsonKey(name: 'answer_style')
  String get answerStyle => throw _privateConstructorUsedError;
  RiasecV2Microcopy get microcopy => throw _privateConstructorUsedError;
  @JsonKey(name: 'checkpoints_every')
  int get checkpointsEvery => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2UiHints to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2UiHints
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2UiHintsCopyWith<RiasecV2UiHints> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2UiHintsCopyWith<$Res> {
  factory $RiasecV2UiHintsCopyWith(
    RiasecV2UiHints value,
    $Res Function(RiasecV2UiHints) then,
  ) = _$RiasecV2UiHintsCopyWithImpl<$Res, RiasecV2UiHints>;
  @useResult
  $Res call({
    @JsonKey(name: 'question_card_style') String questionCardStyle,
    @JsonKey(name: 'answer_style') String answerStyle,
    RiasecV2Microcopy microcopy,
    @JsonKey(name: 'checkpoints_every') int checkpointsEvery,
  });

  $RiasecV2MicrocopyCopyWith<$Res> get microcopy;
}

/// @nodoc
class _$RiasecV2UiHintsCopyWithImpl<$Res, $Val extends RiasecV2UiHints>
    implements $RiasecV2UiHintsCopyWith<$Res> {
  _$RiasecV2UiHintsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2UiHints
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionCardStyle = null,
    Object? answerStyle = null,
    Object? microcopy = null,
    Object? checkpointsEvery = null,
  }) {
    return _then(
      _value.copyWith(
            questionCardStyle: null == questionCardStyle
                ? _value.questionCardStyle
                : questionCardStyle // ignore: cast_nullable_to_non_nullable
                      as String,
            answerStyle: null == answerStyle
                ? _value.answerStyle
                : answerStyle // ignore: cast_nullable_to_non_nullable
                      as String,
            microcopy: null == microcopy
                ? _value.microcopy
                : microcopy // ignore: cast_nullable_to_non_nullable
                      as RiasecV2Microcopy,
            checkpointsEvery: null == checkpointsEvery
                ? _value.checkpointsEvery
                : checkpointsEvery // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of RiasecV2UiHints
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecV2MicrocopyCopyWith<$Res> get microcopy {
    return $RiasecV2MicrocopyCopyWith<$Res>(_value.microcopy, (value) {
      return _then(_value.copyWith(microcopy: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RiasecV2UiHintsImplCopyWith<$Res>
    implements $RiasecV2UiHintsCopyWith<$Res> {
  factory _$$RiasecV2UiHintsImplCopyWith(
    _$RiasecV2UiHintsImpl value,
    $Res Function(_$RiasecV2UiHintsImpl) then,
  ) = __$$RiasecV2UiHintsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'question_card_style') String questionCardStyle,
    @JsonKey(name: 'answer_style') String answerStyle,
    RiasecV2Microcopy microcopy,
    @JsonKey(name: 'checkpoints_every') int checkpointsEvery,
  });

  @override
  $RiasecV2MicrocopyCopyWith<$Res> get microcopy;
}

/// @nodoc
class __$$RiasecV2UiHintsImplCopyWithImpl<$Res>
    extends _$RiasecV2UiHintsCopyWithImpl<$Res, _$RiasecV2UiHintsImpl>
    implements _$$RiasecV2UiHintsImplCopyWith<$Res> {
  __$$RiasecV2UiHintsImplCopyWithImpl(
    _$RiasecV2UiHintsImpl _value,
    $Res Function(_$RiasecV2UiHintsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2UiHints
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionCardStyle = null,
    Object? answerStyle = null,
    Object? microcopy = null,
    Object? checkpointsEvery = null,
  }) {
    return _then(
      _$RiasecV2UiHintsImpl(
        questionCardStyle: null == questionCardStyle
            ? _value.questionCardStyle
            : questionCardStyle // ignore: cast_nullable_to_non_nullable
                  as String,
        answerStyle: null == answerStyle
            ? _value.answerStyle
            : answerStyle // ignore: cast_nullable_to_non_nullable
                  as String,
        microcopy: null == microcopy
            ? _value.microcopy
            : microcopy // ignore: cast_nullable_to_non_nullable
                  as RiasecV2Microcopy,
        checkpointsEvery: null == checkpointsEvery
            ? _value.checkpointsEvery
            : checkpointsEvery // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2UiHintsImpl implements _RiasecV2UiHints {
  const _$RiasecV2UiHintsImpl({
    @JsonKey(name: 'question_card_style') required this.questionCardStyle,
    @JsonKey(name: 'answer_style') required this.answerStyle,
    required this.microcopy,
    @JsonKey(name: 'checkpoints_every') required this.checkpointsEvery,
  });

  factory _$RiasecV2UiHintsImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2UiHintsImplFromJson(json);

  @override
  @JsonKey(name: 'question_card_style')
  final String questionCardStyle;
  @override
  @JsonKey(name: 'answer_style')
  final String answerStyle;
  @override
  final RiasecV2Microcopy microcopy;
  @override
  @JsonKey(name: 'checkpoints_every')
  final int checkpointsEvery;

  @override
  String toString() {
    return 'RiasecV2UiHints(questionCardStyle: $questionCardStyle, answerStyle: $answerStyle, microcopy: $microcopy, checkpointsEvery: $checkpointsEvery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2UiHintsImpl &&
            (identical(other.questionCardStyle, questionCardStyle) ||
                other.questionCardStyle == questionCardStyle) &&
            (identical(other.answerStyle, answerStyle) ||
                other.answerStyle == answerStyle) &&
            (identical(other.microcopy, microcopy) ||
                other.microcopy == microcopy) &&
            (identical(other.checkpointsEvery, checkpointsEvery) ||
                other.checkpointsEvery == checkpointsEvery));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    questionCardStyle,
    answerStyle,
    microcopy,
    checkpointsEvery,
  );

  /// Create a copy of RiasecV2UiHints
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2UiHintsImplCopyWith<_$RiasecV2UiHintsImpl> get copyWith =>
      __$$RiasecV2UiHintsImplCopyWithImpl<_$RiasecV2UiHintsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2UiHintsImplToJson(this);
  }
}

abstract class _RiasecV2UiHints implements RiasecV2UiHints {
  const factory _RiasecV2UiHints({
    @JsonKey(name: 'question_card_style')
    required final String questionCardStyle,
    @JsonKey(name: 'answer_style') required final String answerStyle,
    required final RiasecV2Microcopy microcopy,
    @JsonKey(name: 'checkpoints_every') required final int checkpointsEvery,
  }) = _$RiasecV2UiHintsImpl;

  factory _RiasecV2UiHints.fromJson(Map<String, dynamic> json) =
      _$RiasecV2UiHintsImpl.fromJson;

  @override
  @JsonKey(name: 'question_card_style')
  String get questionCardStyle;
  @override
  @JsonKey(name: 'answer_style')
  String get answerStyle;
  @override
  RiasecV2Microcopy get microcopy;
  @override
  @JsonKey(name: 'checkpoints_every')
  int get checkpointsEvery;

  /// Create a copy of RiasecV2UiHints
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2UiHintsImplCopyWith<_$RiasecV2UiHintsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2Microcopy _$RiasecV2MicrocopyFromJson(Map<String, dynamic> json) {
  return _RiasecV2Microcopy.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Microcopy {
  @JsonKey(name: 'next_disabled')
  String get nextDisabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'checkpoint_title')
  String get checkpointTitle => throw _privateConstructorUsedError;
  @JsonKey(name: 'checkpoint_subtitle')
  String get checkpointSubtitle => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Microcopy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Microcopy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2MicrocopyCopyWith<RiasecV2Microcopy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2MicrocopyCopyWith<$Res> {
  factory $RiasecV2MicrocopyCopyWith(
    RiasecV2Microcopy value,
    $Res Function(RiasecV2Microcopy) then,
  ) = _$RiasecV2MicrocopyCopyWithImpl<$Res, RiasecV2Microcopy>;
  @useResult
  $Res call({
    @JsonKey(name: 'next_disabled') String nextDisabled,
    @JsonKey(name: 'checkpoint_title') String checkpointTitle,
    @JsonKey(name: 'checkpoint_subtitle') String checkpointSubtitle,
  });
}

/// @nodoc
class _$RiasecV2MicrocopyCopyWithImpl<$Res, $Val extends RiasecV2Microcopy>
    implements $RiasecV2MicrocopyCopyWith<$Res> {
  _$RiasecV2MicrocopyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Microcopy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nextDisabled = null,
    Object? checkpointTitle = null,
    Object? checkpointSubtitle = null,
  }) {
    return _then(
      _value.copyWith(
            nextDisabled: null == nextDisabled
                ? _value.nextDisabled
                : nextDisabled // ignore: cast_nullable_to_non_nullable
                      as String,
            checkpointTitle: null == checkpointTitle
                ? _value.checkpointTitle
                : checkpointTitle // ignore: cast_nullable_to_non_nullable
                      as String,
            checkpointSubtitle: null == checkpointSubtitle
                ? _value.checkpointSubtitle
                : checkpointSubtitle // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecV2MicrocopyImplCopyWith<$Res>
    implements $RiasecV2MicrocopyCopyWith<$Res> {
  factory _$$RiasecV2MicrocopyImplCopyWith(
    _$RiasecV2MicrocopyImpl value,
    $Res Function(_$RiasecV2MicrocopyImpl) then,
  ) = __$$RiasecV2MicrocopyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'next_disabled') String nextDisabled,
    @JsonKey(name: 'checkpoint_title') String checkpointTitle,
    @JsonKey(name: 'checkpoint_subtitle') String checkpointSubtitle,
  });
}

/// @nodoc
class __$$RiasecV2MicrocopyImplCopyWithImpl<$Res>
    extends _$RiasecV2MicrocopyCopyWithImpl<$Res, _$RiasecV2MicrocopyImpl>
    implements _$$RiasecV2MicrocopyImplCopyWith<$Res> {
  __$$RiasecV2MicrocopyImplCopyWithImpl(
    _$RiasecV2MicrocopyImpl _value,
    $Res Function(_$RiasecV2MicrocopyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Microcopy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nextDisabled = null,
    Object? checkpointTitle = null,
    Object? checkpointSubtitle = null,
  }) {
    return _then(
      _$RiasecV2MicrocopyImpl(
        nextDisabled: null == nextDisabled
            ? _value.nextDisabled
            : nextDisabled // ignore: cast_nullable_to_non_nullable
                  as String,
        checkpointTitle: null == checkpointTitle
            ? _value.checkpointTitle
            : checkpointTitle // ignore: cast_nullable_to_non_nullable
                  as String,
        checkpointSubtitle: null == checkpointSubtitle
            ? _value.checkpointSubtitle
            : checkpointSubtitle // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2MicrocopyImpl implements _RiasecV2Microcopy {
  const _$RiasecV2MicrocopyImpl({
    @JsonKey(name: 'next_disabled') required this.nextDisabled,
    @JsonKey(name: 'checkpoint_title') required this.checkpointTitle,
    @JsonKey(name: 'checkpoint_subtitle') required this.checkpointSubtitle,
  });

  factory _$RiasecV2MicrocopyImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2MicrocopyImplFromJson(json);

  @override
  @JsonKey(name: 'next_disabled')
  final String nextDisabled;
  @override
  @JsonKey(name: 'checkpoint_title')
  final String checkpointTitle;
  @override
  @JsonKey(name: 'checkpoint_subtitle')
  final String checkpointSubtitle;

  @override
  String toString() {
    return 'RiasecV2Microcopy(nextDisabled: $nextDisabled, checkpointTitle: $checkpointTitle, checkpointSubtitle: $checkpointSubtitle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2MicrocopyImpl &&
            (identical(other.nextDisabled, nextDisabled) ||
                other.nextDisabled == nextDisabled) &&
            (identical(other.checkpointTitle, checkpointTitle) ||
                other.checkpointTitle == checkpointTitle) &&
            (identical(other.checkpointSubtitle, checkpointSubtitle) ||
                other.checkpointSubtitle == checkpointSubtitle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    nextDisabled,
    checkpointTitle,
    checkpointSubtitle,
  );

  /// Create a copy of RiasecV2Microcopy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2MicrocopyImplCopyWith<_$RiasecV2MicrocopyImpl> get copyWith =>
      __$$RiasecV2MicrocopyImplCopyWithImpl<_$RiasecV2MicrocopyImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2MicrocopyImplToJson(this);
  }
}

abstract class _RiasecV2Microcopy implements RiasecV2Microcopy {
  const factory _RiasecV2Microcopy({
    @JsonKey(name: 'next_disabled') required final String nextDisabled,
    @JsonKey(name: 'checkpoint_title') required final String checkpointTitle,
    @JsonKey(name: 'checkpoint_subtitle')
    required final String checkpointSubtitle,
  }) = _$RiasecV2MicrocopyImpl;

  factory _RiasecV2Microcopy.fromJson(Map<String, dynamic> json) =
      _$RiasecV2MicrocopyImpl.fromJson;

  @override
  @JsonKey(name: 'next_disabled')
  String get nextDisabled;
  @override
  @JsonKey(name: 'checkpoint_title')
  String get checkpointTitle;
  @override
  @JsonKey(name: 'checkpoint_subtitle')
  String get checkpointSubtitle;

  /// Create a copy of RiasecV2Microcopy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2MicrocopyImplCopyWith<_$RiasecV2MicrocopyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2Question _$RiasecV2QuestionFromJson(Map<String, dynamic> json) {
  return _RiasecV2Question.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Question {
  String get id => throw _privateConstructorUsedError;
  RiasecV2QuestionType get type => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;
  RiasecV2ForcedPair? get left => throw _privateConstructorUsedError;
  RiasecV2ForcedPair? get right => throw _privateConstructorUsedError;
  List<RiasecV2Option>? get options => throw _privateConstructorUsedError;
  List<RiasecV2ScaleValue>? get scale => throw _privateConstructorUsedError;
  @JsonKey(name: 'weights_by_value')
  Map<String, Map<String, double>>? get weightsByValue =>
      throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Question to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2QuestionCopyWith<RiasecV2Question> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2QuestionCopyWith<$Res> {
  factory $RiasecV2QuestionCopyWith(
    RiasecV2Question value,
    $Res Function(RiasecV2Question) then,
  ) = _$RiasecV2QuestionCopyWithImpl<$Res, RiasecV2Question>;
  @useResult
  $Res call({
    String id,
    RiasecV2QuestionType type,
    String body,
    double weight,
    RiasecV2ForcedPair? left,
    RiasecV2ForcedPair? right,
    List<RiasecV2Option>? options,
    List<RiasecV2ScaleValue>? scale,
    @JsonKey(name: 'weights_by_value')
    Map<String, Map<String, double>>? weightsByValue,
  });

  $RiasecV2ForcedPairCopyWith<$Res>? get left;
  $RiasecV2ForcedPairCopyWith<$Res>? get right;
}

/// @nodoc
class _$RiasecV2QuestionCopyWithImpl<$Res, $Val extends RiasecV2Question>
    implements $RiasecV2QuestionCopyWith<$Res> {
  _$RiasecV2QuestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? body = null,
    Object? weight = null,
    Object? left = freezed,
    Object? right = freezed,
    Object? options = freezed,
    Object? scale = freezed,
    Object? weightsByValue = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as RiasecV2QuestionType,
            body: null == body
                ? _value.body
                : body // ignore: cast_nullable_to_non_nullable
                      as String,
            weight: null == weight
                ? _value.weight
                : weight // ignore: cast_nullable_to_non_nullable
                      as double,
            left: freezed == left
                ? _value.left
                : left // ignore: cast_nullable_to_non_nullable
                      as RiasecV2ForcedPair?,
            right: freezed == right
                ? _value.right
                : right // ignore: cast_nullable_to_non_nullable
                      as RiasecV2ForcedPair?,
            options: freezed == options
                ? _value.options
                : options // ignore: cast_nullable_to_non_nullable
                      as List<RiasecV2Option>?,
            scale: freezed == scale
                ? _value.scale
                : scale // ignore: cast_nullable_to_non_nullable
                      as List<RiasecV2ScaleValue>?,
            weightsByValue: freezed == weightsByValue
                ? _value.weightsByValue
                : weightsByValue // ignore: cast_nullable_to_non_nullable
                      as Map<String, Map<String, double>>?,
          )
          as $Val,
    );
  }

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecV2ForcedPairCopyWith<$Res>? get left {
    if (_value.left == null) {
      return null;
    }

    return $RiasecV2ForcedPairCopyWith<$Res>(_value.left!, (value) {
      return _then(_value.copyWith(left: value) as $Val);
    });
  }

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecV2ForcedPairCopyWith<$Res>? get right {
    if (_value.right == null) {
      return null;
    }

    return $RiasecV2ForcedPairCopyWith<$Res>(_value.right!, (value) {
      return _then(_value.copyWith(right: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RiasecV2QuestionImplCopyWith<$Res>
    implements $RiasecV2QuestionCopyWith<$Res> {
  factory _$$RiasecV2QuestionImplCopyWith(
    _$RiasecV2QuestionImpl value,
    $Res Function(_$RiasecV2QuestionImpl) then,
  ) = __$$RiasecV2QuestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    RiasecV2QuestionType type,
    String body,
    double weight,
    RiasecV2ForcedPair? left,
    RiasecV2ForcedPair? right,
    List<RiasecV2Option>? options,
    List<RiasecV2ScaleValue>? scale,
    @JsonKey(name: 'weights_by_value')
    Map<String, Map<String, double>>? weightsByValue,
  });

  @override
  $RiasecV2ForcedPairCopyWith<$Res>? get left;
  @override
  $RiasecV2ForcedPairCopyWith<$Res>? get right;
}

/// @nodoc
class __$$RiasecV2QuestionImplCopyWithImpl<$Res>
    extends _$RiasecV2QuestionCopyWithImpl<$Res, _$RiasecV2QuestionImpl>
    implements _$$RiasecV2QuestionImplCopyWith<$Res> {
  __$$RiasecV2QuestionImplCopyWithImpl(
    _$RiasecV2QuestionImpl _value,
    $Res Function(_$RiasecV2QuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? body = null,
    Object? weight = null,
    Object? left = freezed,
    Object? right = freezed,
    Object? options = freezed,
    Object? scale = freezed,
    Object? weightsByValue = freezed,
  }) {
    return _then(
      _$RiasecV2QuestionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as RiasecV2QuestionType,
        body: null == body
            ? _value.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as double,
        left: freezed == left
            ? _value.left
            : left // ignore: cast_nullable_to_non_nullable
                  as RiasecV2ForcedPair?,
        right: freezed == right
            ? _value.right
            : right // ignore: cast_nullable_to_non_nullable
                  as RiasecV2ForcedPair?,
        options: freezed == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<RiasecV2Option>?,
        scale: freezed == scale
            ? _value._scale
            : scale // ignore: cast_nullable_to_non_nullable
                  as List<RiasecV2ScaleValue>?,
        weightsByValue: freezed == weightsByValue
            ? _value._weightsByValue
            : weightsByValue // ignore: cast_nullable_to_non_nullable
                  as Map<String, Map<String, double>>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2QuestionImpl implements _RiasecV2Question {
  const _$RiasecV2QuestionImpl({
    required this.id,
    required this.type,
    required this.body,
    required this.weight,
    this.left,
    this.right,
    final List<RiasecV2Option>? options,
    final List<RiasecV2ScaleValue>? scale,
    @JsonKey(name: 'weights_by_value')
    final Map<String, Map<String, double>>? weightsByValue,
  }) : _options = options,
       _scale = scale,
       _weightsByValue = weightsByValue;

  factory _$RiasecV2QuestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2QuestionImplFromJson(json);

  @override
  final String id;
  @override
  final RiasecV2QuestionType type;
  @override
  final String body;
  @override
  final double weight;
  @override
  final RiasecV2ForcedPair? left;
  @override
  final RiasecV2ForcedPair? right;
  final List<RiasecV2Option>? _options;
  @override
  List<RiasecV2Option>? get options {
    final value = _options;
    if (value == null) return null;
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<RiasecV2ScaleValue>? _scale;
  @override
  List<RiasecV2ScaleValue>? get scale {
    final value = _scale;
    if (value == null) return null;
    if (_scale is EqualUnmodifiableListView) return _scale;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, Map<String, double>>? _weightsByValue;
  @override
  @JsonKey(name: 'weights_by_value')
  Map<String, Map<String, double>>? get weightsByValue {
    final value = _weightsByValue;
    if (value == null) return null;
    if (_weightsByValue is EqualUnmodifiableMapView) return _weightsByValue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'RiasecV2Question(id: $id, type: $type, body: $body, weight: $weight, left: $left, right: $right, options: $options, scale: $scale, weightsByValue: $weightsByValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2QuestionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.left, left) || other.left == left) &&
            (identical(other.right, right) || other.right == right) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            const DeepCollectionEquality().equals(other._scale, _scale) &&
            const DeepCollectionEquality().equals(
              other._weightsByValue,
              _weightsByValue,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    body,
    weight,
    left,
    right,
    const DeepCollectionEquality().hash(_options),
    const DeepCollectionEquality().hash(_scale),
    const DeepCollectionEquality().hash(_weightsByValue),
  );

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2QuestionImplCopyWith<_$RiasecV2QuestionImpl> get copyWith =>
      __$$RiasecV2QuestionImplCopyWithImpl<_$RiasecV2QuestionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2QuestionImplToJson(this);
  }
}

abstract class _RiasecV2Question implements RiasecV2Question {
  const factory _RiasecV2Question({
    required final String id,
    required final RiasecV2QuestionType type,
    required final String body,
    required final double weight,
    final RiasecV2ForcedPair? left,
    final RiasecV2ForcedPair? right,
    final List<RiasecV2Option>? options,
    final List<RiasecV2ScaleValue>? scale,
    @JsonKey(name: 'weights_by_value')
    final Map<String, Map<String, double>>? weightsByValue,
  }) = _$RiasecV2QuestionImpl;

  factory _RiasecV2Question.fromJson(Map<String, dynamic> json) =
      _$RiasecV2QuestionImpl.fromJson;

  @override
  String get id;
  @override
  RiasecV2QuestionType get type;
  @override
  String get body;
  @override
  double get weight;
  @override
  RiasecV2ForcedPair? get left;
  @override
  RiasecV2ForcedPair? get right;
  @override
  List<RiasecV2Option>? get options;
  @override
  List<RiasecV2ScaleValue>? get scale;
  @override
  @JsonKey(name: 'weights_by_value')
  Map<String, Map<String, double>>? get weightsByValue;

  /// Create a copy of RiasecV2Question
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2QuestionImplCopyWith<_$RiasecV2QuestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2ForcedPair _$RiasecV2ForcedPairFromJson(Map<String, dynamic> json) {
  return _RiasecV2ForcedPair.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2ForcedPair {
  String get label => throw _privateConstructorUsedError;
  Map<String, double> get weights => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2ForcedPair to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2ForcedPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2ForcedPairCopyWith<RiasecV2ForcedPair> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2ForcedPairCopyWith<$Res> {
  factory $RiasecV2ForcedPairCopyWith(
    RiasecV2ForcedPair value,
    $Res Function(RiasecV2ForcedPair) then,
  ) = _$RiasecV2ForcedPairCopyWithImpl<$Res, RiasecV2ForcedPair>;
  @useResult
  $Res call({String label, Map<String, double> weights});
}

/// @nodoc
class _$RiasecV2ForcedPairCopyWithImpl<$Res, $Val extends RiasecV2ForcedPair>
    implements $RiasecV2ForcedPairCopyWith<$Res> {
  _$RiasecV2ForcedPairCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2ForcedPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? weights = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            weights: null == weights
                ? _value.weights
                : weights // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecV2ForcedPairImplCopyWith<$Res>
    implements $RiasecV2ForcedPairCopyWith<$Res> {
  factory _$$RiasecV2ForcedPairImplCopyWith(
    _$RiasecV2ForcedPairImpl value,
    $Res Function(_$RiasecV2ForcedPairImpl) then,
  ) = __$$RiasecV2ForcedPairImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, Map<String, double> weights});
}

/// @nodoc
class __$$RiasecV2ForcedPairImplCopyWithImpl<$Res>
    extends _$RiasecV2ForcedPairCopyWithImpl<$Res, _$RiasecV2ForcedPairImpl>
    implements _$$RiasecV2ForcedPairImplCopyWith<$Res> {
  __$$RiasecV2ForcedPairImplCopyWithImpl(
    _$RiasecV2ForcedPairImpl _value,
    $Res Function(_$RiasecV2ForcedPairImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2ForcedPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? weights = null}) {
    return _then(
      _$RiasecV2ForcedPairImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        weights: null == weights
            ? _value._weights
            : weights // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2ForcedPairImpl implements _RiasecV2ForcedPair {
  const _$RiasecV2ForcedPairImpl({
    required this.label,
    required final Map<String, double> weights,
  }) : _weights = weights;

  factory _$RiasecV2ForcedPairImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2ForcedPairImplFromJson(json);

  @override
  final String label;
  final Map<String, double> _weights;
  @override
  Map<String, double> get weights {
    if (_weights is EqualUnmodifiableMapView) return _weights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_weights);
  }

  @override
  String toString() {
    return 'RiasecV2ForcedPair(label: $label, weights: $weights)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2ForcedPairImpl &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other._weights, _weights));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    label,
    const DeepCollectionEquality().hash(_weights),
  );

  /// Create a copy of RiasecV2ForcedPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2ForcedPairImplCopyWith<_$RiasecV2ForcedPairImpl> get copyWith =>
      __$$RiasecV2ForcedPairImplCopyWithImpl<_$RiasecV2ForcedPairImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2ForcedPairImplToJson(this);
  }
}

abstract class _RiasecV2ForcedPair implements RiasecV2ForcedPair {
  const factory _RiasecV2ForcedPair({
    required final String label,
    required final Map<String, double> weights,
  }) = _$RiasecV2ForcedPairImpl;

  factory _RiasecV2ForcedPair.fromJson(Map<String, dynamic> json) =
      _$RiasecV2ForcedPairImpl.fromJson;

  @override
  String get label;
  @override
  Map<String, double> get weights;

  /// Create a copy of RiasecV2ForcedPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2ForcedPairImplCopyWith<_$RiasecV2ForcedPairImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2Option _$RiasecV2OptionFromJson(Map<String, dynamic> json) {
  return _RiasecV2Option.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Option {
  String get id => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  Map<String, double> get weights => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Option to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Option
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2OptionCopyWith<RiasecV2Option> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2OptionCopyWith<$Res> {
  factory $RiasecV2OptionCopyWith(
    RiasecV2Option value,
    $Res Function(RiasecV2Option) then,
  ) = _$RiasecV2OptionCopyWithImpl<$Res, RiasecV2Option>;
  @useResult
  $Res call({String id, String label, Map<String, double> weights});
}

/// @nodoc
class _$RiasecV2OptionCopyWithImpl<$Res, $Val extends RiasecV2Option>
    implements $RiasecV2OptionCopyWith<$Res> {
  _$RiasecV2OptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Option
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? label = null, Object? weights = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            weights: null == weights
                ? _value.weights
                : weights // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecV2OptionImplCopyWith<$Res>
    implements $RiasecV2OptionCopyWith<$Res> {
  factory _$$RiasecV2OptionImplCopyWith(
    _$RiasecV2OptionImpl value,
    $Res Function(_$RiasecV2OptionImpl) then,
  ) = __$$RiasecV2OptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String label, Map<String, double> weights});
}

/// @nodoc
class __$$RiasecV2OptionImplCopyWithImpl<$Res>
    extends _$RiasecV2OptionCopyWithImpl<$Res, _$RiasecV2OptionImpl>
    implements _$$RiasecV2OptionImplCopyWith<$Res> {
  __$$RiasecV2OptionImplCopyWithImpl(
    _$RiasecV2OptionImpl _value,
    $Res Function(_$RiasecV2OptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Option
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? label = null, Object? weights = null}) {
    return _then(
      _$RiasecV2OptionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        weights: null == weights
            ? _value._weights
            : weights // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2OptionImpl implements _RiasecV2Option {
  const _$RiasecV2OptionImpl({
    required this.id,
    required this.label,
    required final Map<String, double> weights,
  }) : _weights = weights;

  factory _$RiasecV2OptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2OptionImplFromJson(json);

  @override
  final String id;
  @override
  final String label;
  final Map<String, double> _weights;
  @override
  Map<String, double> get weights {
    if (_weights is EqualUnmodifiableMapView) return _weights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_weights);
  }

  @override
  String toString() {
    return 'RiasecV2Option(id: $id, label: $label, weights: $weights)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2OptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other._weights, _weights));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    label,
    const DeepCollectionEquality().hash(_weights),
  );

  /// Create a copy of RiasecV2Option
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2OptionImplCopyWith<_$RiasecV2OptionImpl> get copyWith =>
      __$$RiasecV2OptionImplCopyWithImpl<_$RiasecV2OptionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2OptionImplToJson(this);
  }
}

abstract class _RiasecV2Option implements RiasecV2Option {
  const factory _RiasecV2Option({
    required final String id,
    required final String label,
    required final Map<String, double> weights,
  }) = _$RiasecV2OptionImpl;

  factory _RiasecV2Option.fromJson(Map<String, dynamic> json) =
      _$RiasecV2OptionImpl.fromJson;

  @override
  String get id;
  @override
  String get label;
  @override
  Map<String, double> get weights;

  /// Create a copy of RiasecV2Option
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2OptionImplCopyWith<_$RiasecV2OptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2ScaleValue _$RiasecV2ScaleValueFromJson(Map<String, dynamic> json) {
  return _RiasecV2ScaleValue.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2ScaleValue {
  int get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2ScaleValue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2ScaleValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2ScaleValueCopyWith<RiasecV2ScaleValue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2ScaleValueCopyWith<$Res> {
  factory $RiasecV2ScaleValueCopyWith(
    RiasecV2ScaleValue value,
    $Res Function(RiasecV2ScaleValue) then,
  ) = _$RiasecV2ScaleValueCopyWithImpl<$Res, RiasecV2ScaleValue>;
  @useResult
  $Res call({int value, String label});
}

/// @nodoc
class _$RiasecV2ScaleValueCopyWithImpl<$Res, $Val extends RiasecV2ScaleValue>
    implements $RiasecV2ScaleValueCopyWith<$Res> {
  _$RiasecV2ScaleValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2ScaleValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = null, Object? label = null}) {
    return _then(
      _value.copyWith(
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as int,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecV2ScaleValueImplCopyWith<$Res>
    implements $RiasecV2ScaleValueCopyWith<$Res> {
  factory _$$RiasecV2ScaleValueImplCopyWith(
    _$RiasecV2ScaleValueImpl value,
    $Res Function(_$RiasecV2ScaleValueImpl) then,
  ) = __$$RiasecV2ScaleValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int value, String label});
}

/// @nodoc
class __$$RiasecV2ScaleValueImplCopyWithImpl<$Res>
    extends _$RiasecV2ScaleValueCopyWithImpl<$Res, _$RiasecV2ScaleValueImpl>
    implements _$$RiasecV2ScaleValueImplCopyWith<$Res> {
  __$$RiasecV2ScaleValueImplCopyWithImpl(
    _$RiasecV2ScaleValueImpl _value,
    $Res Function(_$RiasecV2ScaleValueImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2ScaleValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = null, Object? label = null}) {
    return _then(
      _$RiasecV2ScaleValueImpl(
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as int,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2ScaleValueImpl implements _RiasecV2ScaleValue {
  const _$RiasecV2ScaleValueImpl({required this.value, required this.label});

  factory _$RiasecV2ScaleValueImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2ScaleValueImplFromJson(json);

  @override
  final int value;
  @override
  final String label;

  @override
  String toString() {
    return 'RiasecV2ScaleValue(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2ScaleValueImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  /// Create a copy of RiasecV2ScaleValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2ScaleValueImplCopyWith<_$RiasecV2ScaleValueImpl> get copyWith =>
      __$$RiasecV2ScaleValueImplCopyWithImpl<_$RiasecV2ScaleValueImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2ScaleValueImplToJson(this);
  }
}

abstract class _RiasecV2ScaleValue implements RiasecV2ScaleValue {
  const factory _RiasecV2ScaleValue({
    required final int value,
    required final String label,
  }) = _$RiasecV2ScaleValueImpl;

  factory _RiasecV2ScaleValue.fromJson(Map<String, dynamic> json) =
      _$RiasecV2ScaleValueImpl.fromJson;

  @override
  int get value;
  @override
  String get label;

  /// Create a copy of RiasecV2ScaleValue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2ScaleValueImplCopyWith<_$RiasecV2ScaleValueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiasecV2Quiz _$RiasecV2QuizFromJson(Map<String, dynamic> json) {
  return _RiasecV2Quiz.fromJson(json);
}

/// @nodoc
mixin _$RiasecV2Quiz {
  RiasecV2Meta get meta => throw _privateConstructorUsedError;
  List<RiasecV2Dimension> get dimensions => throw _privateConstructorUsedError;
  @JsonKey(name: 'ui_hints')
  RiasecV2UiHints get uiHints => throw _privateConstructorUsedError;
  List<RiasecV2Question> get questions => throw _privateConstructorUsedError;

  /// Serializes this RiasecV2Quiz to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecV2QuizCopyWith<RiasecV2Quiz> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecV2QuizCopyWith<$Res> {
  factory $RiasecV2QuizCopyWith(
    RiasecV2Quiz value,
    $Res Function(RiasecV2Quiz) then,
  ) = _$RiasecV2QuizCopyWithImpl<$Res, RiasecV2Quiz>;
  @useResult
  $Res call({
    RiasecV2Meta meta,
    List<RiasecV2Dimension> dimensions,
    @JsonKey(name: 'ui_hints') RiasecV2UiHints uiHints,
    List<RiasecV2Question> questions,
  });

  $RiasecV2MetaCopyWith<$Res> get meta;
  $RiasecV2UiHintsCopyWith<$Res> get uiHints;
}

/// @nodoc
class _$RiasecV2QuizCopyWithImpl<$Res, $Val extends RiasecV2Quiz>
    implements $RiasecV2QuizCopyWith<$Res> {
  _$RiasecV2QuizCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? dimensions = null,
    Object? uiHints = null,
    Object? questions = null,
  }) {
    return _then(
      _value.copyWith(
            meta: null == meta
                ? _value.meta
                : meta // ignore: cast_nullable_to_non_nullable
                      as RiasecV2Meta,
            dimensions: null == dimensions
                ? _value.dimensions
                : dimensions // ignore: cast_nullable_to_non_nullable
                      as List<RiasecV2Dimension>,
            uiHints: null == uiHints
                ? _value.uiHints
                : uiHints // ignore: cast_nullable_to_non_nullable
                      as RiasecV2UiHints,
            questions: null == questions
                ? _value.questions
                : questions // ignore: cast_nullable_to_non_nullable
                      as List<RiasecV2Question>,
          )
          as $Val,
    );
  }

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecV2MetaCopyWith<$Res> get meta {
    return $RiasecV2MetaCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiasecV2UiHintsCopyWith<$Res> get uiHints {
    return $RiasecV2UiHintsCopyWith<$Res>(_value.uiHints, (value) {
      return _then(_value.copyWith(uiHints: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RiasecV2QuizImplCopyWith<$Res>
    implements $RiasecV2QuizCopyWith<$Res> {
  factory _$$RiasecV2QuizImplCopyWith(
    _$RiasecV2QuizImpl value,
    $Res Function(_$RiasecV2QuizImpl) then,
  ) = __$$RiasecV2QuizImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RiasecV2Meta meta,
    List<RiasecV2Dimension> dimensions,
    @JsonKey(name: 'ui_hints') RiasecV2UiHints uiHints,
    List<RiasecV2Question> questions,
  });

  @override
  $RiasecV2MetaCopyWith<$Res> get meta;
  @override
  $RiasecV2UiHintsCopyWith<$Res> get uiHints;
}

/// @nodoc
class __$$RiasecV2QuizImplCopyWithImpl<$Res>
    extends _$RiasecV2QuizCopyWithImpl<$Res, _$RiasecV2QuizImpl>
    implements _$$RiasecV2QuizImplCopyWith<$Res> {
  __$$RiasecV2QuizImplCopyWithImpl(
    _$RiasecV2QuizImpl _value,
    $Res Function(_$RiasecV2QuizImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meta = null,
    Object? dimensions = null,
    Object? uiHints = null,
    Object? questions = null,
  }) {
    return _then(
      _$RiasecV2QuizImpl(
        meta: null == meta
            ? _value.meta
            : meta // ignore: cast_nullable_to_non_nullable
                  as RiasecV2Meta,
        dimensions: null == dimensions
            ? _value._dimensions
            : dimensions // ignore: cast_nullable_to_non_nullable
                  as List<RiasecV2Dimension>,
        uiHints: null == uiHints
            ? _value.uiHints
            : uiHints // ignore: cast_nullable_to_non_nullable
                  as RiasecV2UiHints,
        questions: null == questions
            ? _value._questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<RiasecV2Question>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecV2QuizImpl implements _RiasecV2Quiz {
  const _$RiasecV2QuizImpl({
    required this.meta,
    required final List<RiasecV2Dimension> dimensions,
    @JsonKey(name: 'ui_hints') required this.uiHints,
    required final List<RiasecV2Question> questions,
  }) : _dimensions = dimensions,
       _questions = questions;

  factory _$RiasecV2QuizImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecV2QuizImplFromJson(json);

  @override
  final RiasecV2Meta meta;
  final List<RiasecV2Dimension> _dimensions;
  @override
  List<RiasecV2Dimension> get dimensions {
    if (_dimensions is EqualUnmodifiableListView) return _dimensions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dimensions);
  }

  @override
  @JsonKey(name: 'ui_hints')
  final RiasecV2UiHints uiHints;
  final List<RiasecV2Question> _questions;
  @override
  List<RiasecV2Question> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  String toString() {
    return 'RiasecV2Quiz(meta: $meta, dimensions: $dimensions, uiHints: $uiHints, questions: $questions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecV2QuizImpl &&
            (identical(other.meta, meta) || other.meta == meta) &&
            const DeepCollectionEquality().equals(
              other._dimensions,
              _dimensions,
            ) &&
            (identical(other.uiHints, uiHints) || other.uiHints == uiHints) &&
            const DeepCollectionEquality().equals(
              other._questions,
              _questions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    meta,
    const DeepCollectionEquality().hash(_dimensions),
    uiHints,
    const DeepCollectionEquality().hash(_questions),
  );

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecV2QuizImplCopyWith<_$RiasecV2QuizImpl> get copyWith =>
      __$$RiasecV2QuizImplCopyWithImpl<_$RiasecV2QuizImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecV2QuizImplToJson(this);
  }
}

abstract class _RiasecV2Quiz implements RiasecV2Quiz {
  const factory _RiasecV2Quiz({
    required final RiasecV2Meta meta,
    required final List<RiasecV2Dimension> dimensions,
    @JsonKey(name: 'ui_hints') required final RiasecV2UiHints uiHints,
    required final List<RiasecV2Question> questions,
  }) = _$RiasecV2QuizImpl;

  factory _RiasecV2Quiz.fromJson(Map<String, dynamic> json) =
      _$RiasecV2QuizImpl.fromJson;

  @override
  RiasecV2Meta get meta;
  @override
  List<RiasecV2Dimension> get dimensions;
  @override
  @JsonKey(name: 'ui_hints')
  RiasecV2UiHints get uiHints;
  @override
  List<RiasecV2Question> get questions;

  /// Create a copy of RiasecV2Quiz
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecV2QuizImplCopyWith<_$RiasecV2QuizImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
