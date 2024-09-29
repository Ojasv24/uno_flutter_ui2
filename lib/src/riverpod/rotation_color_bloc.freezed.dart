// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rotation_color_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RotationColorState {
  Color get currentColor => throw _privateConstructorUsedError;
  Color get prevousColor => throw _privateConstructorUsedError;
  bool get isForward => throw _privateConstructorUsedError;
  Enum$Direction get currentDirection => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RotationColorStateCopyWith<RotationColorState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RotationColorStateCopyWith<$Res> {
  factory $RotationColorStateCopyWith(
          RotationColorState value, $Res Function(RotationColorState) then) =
      _$RotationColorStateCopyWithImpl<$Res, RotationColorState>;
  @useResult
  $Res call(
      {Color currentColor,
      Color prevousColor,
      bool isForward,
      Enum$Direction currentDirection});
}

/// @nodoc
class _$RotationColorStateCopyWithImpl<$Res, $Val extends RotationColorState>
    implements $RotationColorStateCopyWith<$Res> {
  _$RotationColorStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentColor = null,
    Object? prevousColor = null,
    Object? isForward = null,
    Object? currentDirection = null,
  }) {
    return _then(_value.copyWith(
      currentColor: null == currentColor
          ? _value.currentColor
          : currentColor // ignore: cast_nullable_to_non_nullable
              as Color,
      prevousColor: null == prevousColor
          ? _value.prevousColor
          : prevousColor // ignore: cast_nullable_to_non_nullable
              as Color,
      isForward: null == isForward
          ? _value.isForward
          : isForward // ignore: cast_nullable_to_non_nullable
              as bool,
      currentDirection: null == currentDirection
          ? _value.currentDirection
          : currentDirection // ignore: cast_nullable_to_non_nullable
              as Enum$Direction,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RotationColorStateImplCopyWith<$Res>
    implements $RotationColorStateCopyWith<$Res> {
  factory _$$RotationColorStateImplCopyWith(_$RotationColorStateImpl value,
          $Res Function(_$RotationColorStateImpl) then) =
      __$$RotationColorStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Color currentColor,
      Color prevousColor,
      bool isForward,
      Enum$Direction currentDirection});
}

/// @nodoc
class __$$RotationColorStateImplCopyWithImpl<$Res>
    extends _$RotationColorStateCopyWithImpl<$Res, _$RotationColorStateImpl>
    implements _$$RotationColorStateImplCopyWith<$Res> {
  __$$RotationColorStateImplCopyWithImpl(_$RotationColorStateImpl _value,
      $Res Function(_$RotationColorStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentColor = null,
    Object? prevousColor = null,
    Object? isForward = null,
    Object? currentDirection = null,
  }) {
    return _then(_$RotationColorStateImpl(
      currentColor: null == currentColor
          ? _value.currentColor
          : currentColor // ignore: cast_nullable_to_non_nullable
              as Color,
      prevousColor: null == prevousColor
          ? _value.prevousColor
          : prevousColor // ignore: cast_nullable_to_non_nullable
              as Color,
      isForward: null == isForward
          ? _value.isForward
          : isForward // ignore: cast_nullable_to_non_nullable
              as bool,
      currentDirection: null == currentDirection
          ? _value.currentDirection
          : currentDirection // ignore: cast_nullable_to_non_nullable
              as Enum$Direction,
    ));
  }
}

/// @nodoc

class _$RotationColorStateImpl implements _RotationColorState {
  const _$RotationColorStateImpl(
      {required this.currentColor,
      required this.prevousColor,
      required this.isForward,
      required this.currentDirection});

  @override
  final Color currentColor;
  @override
  final Color prevousColor;
  @override
  final bool isForward;
  @override
  final Enum$Direction currentDirection;

  @override
  String toString() {
    return 'RotationColorState(currentColor: $currentColor, prevousColor: $prevousColor, isForward: $isForward, currentDirection: $currentDirection)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RotationColorStateImpl &&
            (identical(other.currentColor, currentColor) ||
                other.currentColor == currentColor) &&
            (identical(other.prevousColor, prevousColor) ||
                other.prevousColor == prevousColor) &&
            (identical(other.isForward, isForward) ||
                other.isForward == isForward) &&
            (identical(other.currentDirection, currentDirection) ||
                other.currentDirection == currentDirection));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, currentColor, prevousColor, isForward, currentDirection);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RotationColorStateImplCopyWith<_$RotationColorStateImpl> get copyWith =>
      __$$RotationColorStateImplCopyWithImpl<_$RotationColorStateImpl>(
          this, _$identity);
}

abstract class _RotationColorState implements RotationColorState {
  const factory _RotationColorState(
          {required final Color currentColor,
          required final Color prevousColor,
          required final bool isForward,
          required final Enum$Direction currentDirection}) =
      _$RotationColorStateImpl;

  @override
  Color get currentColor;
  @override
  Color get prevousColor;
  @override
  bool get isForward;
  @override
  Enum$Direction get currentDirection;
  @override
  @JsonKey(ignore: true)
  _$$RotationColorStateImplCopyWith<_$RotationColorStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
