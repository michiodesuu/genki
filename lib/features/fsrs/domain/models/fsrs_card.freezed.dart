// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fsrs_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FSRSCard _$FSRSCardFromJson(Map<String, dynamic> json) {
  return _FSRSCard.fromJson(json);
}

/// @nodoc
mixin _$FSRSCard {
  double get difficulty => throw _privateConstructorUsedError;
  double get stability => throw _privateConstructorUsedError;
  DateTime get lastReviewDate => throw _privateConstructorUsedError;
  DateTime get dueDate => throw _privateConstructorUsedError;
  int get repsCount => throw _privateConstructorUsedError;
  int get lapsesCount => throw _privateConstructorUsedError;
  FSRSState get state => throw _privateConstructorUsedError;

  /// Serializes this FSRSCard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FSRSCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FSRSCardCopyWith<FSRSCard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FSRSCardCopyWith<$Res> {
  factory $FSRSCardCopyWith(FSRSCard value, $Res Function(FSRSCard) then) =
      _$FSRSCardCopyWithImpl<$Res, FSRSCard>;
  @useResult
  $Res call(
      {double difficulty,
      double stability,
      DateTime lastReviewDate,
      DateTime dueDate,
      int repsCount,
      int lapsesCount,
      FSRSState state});
}

/// @nodoc
class _$FSRSCardCopyWithImpl<$Res, $Val extends FSRSCard>
    implements $FSRSCardCopyWith<$Res> {
  _$FSRSCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FSRSCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? difficulty = null,
    Object? stability = null,
    Object? lastReviewDate = null,
    Object? dueDate = null,
    Object? repsCount = null,
    Object? lapsesCount = null,
    Object? state = null,
  }) {
    return _then(_value.copyWith(
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as double,
      stability: null == stability
          ? _value.stability
          : stability // ignore: cast_nullable_to_non_nullable
              as double,
      lastReviewDate: null == lastReviewDate
          ? _value.lastReviewDate
          : lastReviewDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      repsCount: null == repsCount
          ? _value.repsCount
          : repsCount // ignore: cast_nullable_to_non_nullable
              as int,
      lapsesCount: null == lapsesCount
          ? _value.lapsesCount
          : lapsesCount // ignore: cast_nullable_to_non_nullable
              as int,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as FSRSState,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FSRSCardImplCopyWith<$Res>
    implements $FSRSCardCopyWith<$Res> {
  factory _$$FSRSCardImplCopyWith(
          _$FSRSCardImpl value, $Res Function(_$FSRSCardImpl) then) =
      __$$FSRSCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double difficulty,
      double stability,
      DateTime lastReviewDate,
      DateTime dueDate,
      int repsCount,
      int lapsesCount,
      FSRSState state});
}

/// @nodoc
class __$$FSRSCardImplCopyWithImpl<$Res>
    extends _$FSRSCardCopyWithImpl<$Res, _$FSRSCardImpl>
    implements _$$FSRSCardImplCopyWith<$Res> {
  __$$FSRSCardImplCopyWithImpl(
      _$FSRSCardImpl _value, $Res Function(_$FSRSCardImpl) _then)
      : super(_value, _then);

  /// Create a copy of FSRSCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? difficulty = null,
    Object? stability = null,
    Object? lastReviewDate = null,
    Object? dueDate = null,
    Object? repsCount = null,
    Object? lapsesCount = null,
    Object? state = null,
  }) {
    return _then(_$FSRSCardImpl(
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as double,
      stability: null == stability
          ? _value.stability
          : stability // ignore: cast_nullable_to_non_nullable
              as double,
      lastReviewDate: null == lastReviewDate
          ? _value.lastReviewDate
          : lastReviewDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      repsCount: null == repsCount
          ? _value.repsCount
          : repsCount // ignore: cast_nullable_to_non_nullable
              as int,
      lapsesCount: null == lapsesCount
          ? _value.lapsesCount
          : lapsesCount // ignore: cast_nullable_to_non_nullable
              as int,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as FSRSState,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FSRSCardImpl implements _FSRSCard {
  const _$FSRSCardImpl(
      {required this.difficulty,
      required this.stability,
      required this.lastReviewDate,
      required this.dueDate,
      required this.repsCount,
      required this.lapsesCount,
      required this.state});

  factory _$FSRSCardImpl.fromJson(Map<String, dynamic> json) =>
      _$$FSRSCardImplFromJson(json);

  @override
  final double difficulty;
  @override
  final double stability;
  @override
  final DateTime lastReviewDate;
  @override
  final DateTime dueDate;
  @override
  final int repsCount;
  @override
  final int lapsesCount;
  @override
  final FSRSState state;

  @override
  String toString() {
    return 'FSRSCard(difficulty: $difficulty, stability: $stability, lastReviewDate: $lastReviewDate, dueDate: $dueDate, repsCount: $repsCount, lapsesCount: $lapsesCount, state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FSRSCardImpl &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.stability, stability) ||
                other.stability == stability) &&
            (identical(other.lastReviewDate, lastReviewDate) ||
                other.lastReviewDate == lastReviewDate) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.repsCount, repsCount) ||
                other.repsCount == repsCount) &&
            (identical(other.lapsesCount, lapsesCount) ||
                other.lapsesCount == lapsesCount) &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, difficulty, stability,
      lastReviewDate, dueDate, repsCount, lapsesCount, state);

  /// Create a copy of FSRSCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FSRSCardImplCopyWith<_$FSRSCardImpl> get copyWith =>
      __$$FSRSCardImplCopyWithImpl<_$FSRSCardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FSRSCardImplToJson(
      this,
    );
  }
}

abstract class _FSRSCard implements FSRSCard {
  const factory _FSRSCard(
      {required final double difficulty,
      required final double stability,
      required final DateTime lastReviewDate,
      required final DateTime dueDate,
      required final int repsCount,
      required final int lapsesCount,
      required final FSRSState state}) = _$FSRSCardImpl;

  factory _FSRSCard.fromJson(Map<String, dynamic> json) =
      _$FSRSCardImpl.fromJson;

  @override
  double get difficulty;
  @override
  double get stability;
  @override
  DateTime get lastReviewDate;
  @override
  DateTime get dueDate;
  @override
  int get repsCount;
  @override
  int get lapsesCount;
  @override
  FSRSState get state;

  /// Create a copy of FSRSCard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FSRSCardImplCopyWith<_$FSRSCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
