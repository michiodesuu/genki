// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kg_node.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KgNode _$KgNodeFromJson(Map<String, dynamic> json) {
  return _KgNode.fromJson(json);
}

/// @nodoc
mixin _$KgNode {
  String get id => throw _privateConstructorUsedError;

  /// Node Type identifier: e.g., 'Radical', 'Kanji', 'Vocab', 'Grammar'
  String get label => throw _privateConstructorUsedError;

  /// Display name / Primary representation
  String get name => throw _privateConstructorUsedError;

  /// Flexible JSON properties mapped as Dart Maps, allowing varying data structures
  /// depending on if it is a Radical (visual data) vs a Grammar point (ruleset)
  Map<String, dynamic> get properties => throw _privateConstructorUsedError;

  /// Serializes this KgNode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of KgNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KgNodeCopyWith<KgNode> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KgNodeCopyWith<$Res> {
  factory $KgNodeCopyWith(KgNode value, $Res Function(KgNode) then) =
      _$KgNodeCopyWithImpl<$Res, KgNode>;
  @useResult
  $Res call(
      {String id, String label, String name, Map<String, dynamic> properties});
}

/// @nodoc
class _$KgNodeCopyWithImpl<$Res, $Val extends KgNode>
    implements $KgNodeCopyWith<$Res> {
  _$KgNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KgNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? name = null,
    Object? properties = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      properties: null == properties
          ? _value.properties
          : properties // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KgNodeImplCopyWith<$Res> implements $KgNodeCopyWith<$Res> {
  factory _$$KgNodeImplCopyWith(
          _$KgNodeImpl value, $Res Function(_$KgNodeImpl) then) =
      __$$KgNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String label, String name, Map<String, dynamic> properties});
}

/// @nodoc
class __$$KgNodeImplCopyWithImpl<$Res>
    extends _$KgNodeCopyWithImpl<$Res, _$KgNodeImpl>
    implements _$$KgNodeImplCopyWith<$Res> {
  __$$KgNodeImplCopyWithImpl(
      _$KgNodeImpl _value, $Res Function(_$KgNodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of KgNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? label = null,
    Object? name = null,
    Object? properties = null,
  }) {
    return _then(_$KgNodeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      properties: null == properties
          ? _value._properties
          : properties // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KgNodeImpl implements _KgNode {
  const _$KgNodeImpl(
      {required this.id,
      required this.label,
      required this.name,
      required final Map<String, dynamic> properties})
      : _properties = properties;

  factory _$KgNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$KgNodeImplFromJson(json);

  @override
  final String id;

  /// Node Type identifier: e.g., 'Radical', 'Kanji', 'Vocab', 'Grammar'
  @override
  final String label;

  /// Display name / Primary representation
  @override
  final String name;

  /// Flexible JSON properties mapped as Dart Maps, allowing varying data structures
  /// depending on if it is a Radical (visual data) vs a Grammar point (ruleset)
  final Map<String, dynamic> _properties;

  /// Flexible JSON properties mapped as Dart Maps, allowing varying data structures
  /// depending on if it is a Radical (visual data) vs a Grammar point (ruleset)
  @override
  Map<String, dynamic> get properties {
    if (_properties is EqualUnmodifiableMapView) return _properties;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_properties);
  }

  @override
  String toString() {
    return 'KgNode(id: $id, label: $label, name: $name, properties: $properties)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KgNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._properties, _properties));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, label, name,
      const DeepCollectionEquality().hash(_properties));

  /// Create a copy of KgNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KgNodeImplCopyWith<_$KgNodeImpl> get copyWith =>
      __$$KgNodeImplCopyWithImpl<_$KgNodeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KgNodeImplToJson(
      this,
    );
  }
}

abstract class _KgNode implements KgNode {
  const factory _KgNode(
      {required final String id,
      required final String label,
      required final String name,
      required final Map<String, dynamic> properties}) = _$KgNodeImpl;

  factory _KgNode.fromJson(Map<String, dynamic> json) = _$KgNodeImpl.fromJson;

  @override
  String get id;

  /// Node Type identifier: e.g., 'Radical', 'Kanji', 'Vocab', 'Grammar'
  @override
  String get label;

  /// Display name / Primary representation
  @override
  String get name;

  /// Flexible JSON properties mapped as Dart Maps, allowing varying data structures
  /// depending on if it is a Radical (visual data) vs a Grammar point (ruleset)
  @override
  Map<String, dynamic> get properties;

  /// Create a copy of KgNode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KgNodeImplCopyWith<_$KgNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
