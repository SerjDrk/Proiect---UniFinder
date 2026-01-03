// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'riasec_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RiasecProfile _$RiasecProfileFromJson(Map<String, dynamic> json) {
  return _RiasecProfile.fromJson(json);
}

/// @nodoc
mixin _$RiasecProfile {
  double get realistic => throw _privateConstructorUsedError;
  double get investigative => throw _privateConstructorUsedError;
  double get artistic => throw _privateConstructorUsedError;
  double get social => throw _privateConstructorUsedError;
  double get enterprising => throw _privateConstructorUsedError;
  double get conventional => throw _privateConstructorUsedError;

  /// Serializes this RiasecProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiasecProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiasecProfileCopyWith<RiasecProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiasecProfileCopyWith<$Res> {
  factory $RiasecProfileCopyWith(
    RiasecProfile value,
    $Res Function(RiasecProfile) then,
  ) = _$RiasecProfileCopyWithImpl<$Res, RiasecProfile>;
  @useResult
  $Res call({
    double realistic,
    double investigative,
    double artistic,
    double social,
    double enterprising,
    double conventional,
  });
}

/// @nodoc
class _$RiasecProfileCopyWithImpl<$Res, $Val extends RiasecProfile>
    implements $RiasecProfileCopyWith<$Res> {
  _$RiasecProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiasecProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? realistic = null,
    Object? investigative = null,
    Object? artistic = null,
    Object? social = null,
    Object? enterprising = null,
    Object? conventional = null,
  }) {
    return _then(
      _value.copyWith(
            realistic: null == realistic
                ? _value.realistic
                : realistic // ignore: cast_nullable_to_non_nullable
                      as double,
            investigative: null == investigative
                ? _value.investigative
                : investigative // ignore: cast_nullable_to_non_nullable
                      as double,
            artistic: null == artistic
                ? _value.artistic
                : artistic // ignore: cast_nullable_to_non_nullable
                      as double,
            social: null == social
                ? _value.social
                : social // ignore: cast_nullable_to_non_nullable
                      as double,
            enterprising: null == enterprising
                ? _value.enterprising
                : enterprising // ignore: cast_nullable_to_non_nullable
                      as double,
            conventional: null == conventional
                ? _value.conventional
                : conventional // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiasecProfileImplCopyWith<$Res>
    implements $RiasecProfileCopyWith<$Res> {
  factory _$$RiasecProfileImplCopyWith(
    _$RiasecProfileImpl value,
    $Res Function(_$RiasecProfileImpl) then,
  ) = __$$RiasecProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double realistic,
    double investigative,
    double artistic,
    double social,
    double enterprising,
    double conventional,
  });
}

/// @nodoc
class __$$RiasecProfileImplCopyWithImpl<$Res>
    extends _$RiasecProfileCopyWithImpl<$Res, _$RiasecProfileImpl>
    implements _$$RiasecProfileImplCopyWith<$Res> {
  __$$RiasecProfileImplCopyWithImpl(
    _$RiasecProfileImpl _value,
    $Res Function(_$RiasecProfileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiasecProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? realistic = null,
    Object? investigative = null,
    Object? artistic = null,
    Object? social = null,
    Object? enterprising = null,
    Object? conventional = null,
  }) {
    return _then(
      _$RiasecProfileImpl(
        realistic: null == realistic
            ? _value.realistic
            : realistic // ignore: cast_nullable_to_non_nullable
                  as double,
        investigative: null == investigative
            ? _value.investigative
            : investigative // ignore: cast_nullable_to_non_nullable
                  as double,
        artistic: null == artistic
            ? _value.artistic
            : artistic // ignore: cast_nullable_to_non_nullable
                  as double,
        social: null == social
            ? _value.social
            : social // ignore: cast_nullable_to_non_nullable
                  as double,
        enterprising: null == enterprising
            ? _value.enterprising
            : enterprising // ignore: cast_nullable_to_non_nullable
                  as double,
        conventional: null == conventional
            ? _value.conventional
            : conventional // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiasecProfileImpl extends _RiasecProfile {
  const _$RiasecProfileImpl({
    this.realistic = 0.0,
    this.investigative = 0.0,
    this.artistic = 0.0,
    this.social = 0.0,
    this.enterprising = 0.0,
    this.conventional = 0.0,
  }) : super._();

  factory _$RiasecProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiasecProfileImplFromJson(json);

  @override
  @JsonKey()
  final double realistic;
  @override
  @JsonKey()
  final double investigative;
  @override
  @JsonKey()
  final double artistic;
  @override
  @JsonKey()
  final double social;
  @override
  @JsonKey()
  final double enterprising;
  @override
  @JsonKey()
  final double conventional;

  @override
  String toString() {
    return 'RiasecProfile(realistic: $realistic, investigative: $investigative, artistic: $artistic, social: $social, enterprising: $enterprising, conventional: $conventional)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiasecProfileImpl &&
            (identical(other.realistic, realistic) ||
                other.realistic == realistic) &&
            (identical(other.investigative, investigative) ||
                other.investigative == investigative) &&
            (identical(other.artistic, artistic) ||
                other.artistic == artistic) &&
            (identical(other.social, social) || other.social == social) &&
            (identical(other.enterprising, enterprising) ||
                other.enterprising == enterprising) &&
            (identical(other.conventional, conventional) ||
                other.conventional == conventional));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    realistic,
    investigative,
    artistic,
    social,
    enterprising,
    conventional,
  );

  /// Create a copy of RiasecProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiasecProfileImplCopyWith<_$RiasecProfileImpl> get copyWith =>
      __$$RiasecProfileImplCopyWithImpl<_$RiasecProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiasecProfileImplToJson(this);
  }
}

abstract class _RiasecProfile extends RiasecProfile {
  const factory _RiasecProfile({
    final double realistic,
    final double investigative,
    final double artistic,
    final double social,
    final double enterprising,
    final double conventional,
  }) = _$RiasecProfileImpl;
  const _RiasecProfile._() : super._();

  factory _RiasecProfile.fromJson(Map<String, dynamic> json) =
      _$RiasecProfileImpl.fromJson;

  @override
  double get realistic;
  @override
  double get investigative;
  @override
  double get artistic;
  @override
  double get social;
  @override
  double get enterprising;
  @override
  double get conventional;

  /// Create a copy of RiasecProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiasecProfileImplCopyWith<_$RiasecProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
