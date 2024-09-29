// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NewCard {
  Fragment$CardFragmnet get card => throw _privateConstructorUsedError;
  (double, double) get cardPostion => throw _privateConstructorUsedError;
  double get cardRotaion => throw _privateConstructorUsedError;
  double get cardHeight => throw _privateConstructorUsedError;
  double get cardWidth => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;
  Key get key => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $NewCardCopyWith<NewCard> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewCardCopyWith<$Res> {
  factory $NewCardCopyWith(NewCard value, $Res Function(NewCard) then) =
      _$NewCardCopyWithImpl<$Res, NewCard>;
  @useResult
  $Res call(
      {Fragment$CardFragmnet card,
      (double, double) cardPostion,
      double cardRotaion,
      double cardHeight,
      double cardWidth,
      bool isSelected,
      Key key});
}

/// @nodoc
class _$NewCardCopyWithImpl<$Res, $Val extends NewCard>
    implements $NewCardCopyWith<$Res> {
  _$NewCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? card = null,
    Object? cardPostion = null,
    Object? cardRotaion = null,
    Object? cardHeight = null,
    Object? cardWidth = null,
    Object? isSelected = null,
    Object? key = null,
  }) {
    return _then(_value.copyWith(
      card: null == card
          ? _value.card
          : card // ignore: cast_nullable_to_non_nullable
              as Fragment$CardFragmnet,
      cardPostion: null == cardPostion
          ? _value.cardPostion
          : cardPostion // ignore: cast_nullable_to_non_nullable
              as (double, double),
      cardRotaion: null == cardRotaion
          ? _value.cardRotaion
          : cardRotaion // ignore: cast_nullable_to_non_nullable
              as double,
      cardHeight: null == cardHeight
          ? _value.cardHeight
          : cardHeight // ignore: cast_nullable_to_non_nullable
              as double,
      cardWidth: null == cardWidth
          ? _value.cardWidth
          : cardWidth // ignore: cast_nullable_to_non_nullable
              as double,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as Key,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewCardImplCopyWith<$Res> implements $NewCardCopyWith<$Res> {
  factory _$$NewCardImplCopyWith(
          _$NewCardImpl value, $Res Function(_$NewCardImpl) then) =
      __$$NewCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Fragment$CardFragmnet card,
      (double, double) cardPostion,
      double cardRotaion,
      double cardHeight,
      double cardWidth,
      bool isSelected,
      Key key});
}

/// @nodoc
class __$$NewCardImplCopyWithImpl<$Res>
    extends _$NewCardCopyWithImpl<$Res, _$NewCardImpl>
    implements _$$NewCardImplCopyWith<$Res> {
  __$$NewCardImplCopyWithImpl(
      _$NewCardImpl _value, $Res Function(_$NewCardImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? card = null,
    Object? cardPostion = null,
    Object? cardRotaion = null,
    Object? cardHeight = null,
    Object? cardWidth = null,
    Object? isSelected = null,
    Object? key = null,
  }) {
    return _then(_$NewCardImpl(
      card: null == card
          ? _value.card
          : card // ignore: cast_nullable_to_non_nullable
              as Fragment$CardFragmnet,
      cardPostion: null == cardPostion
          ? _value.cardPostion
          : cardPostion // ignore: cast_nullable_to_non_nullable
              as (double, double),
      cardRotaion: null == cardRotaion
          ? _value.cardRotaion
          : cardRotaion // ignore: cast_nullable_to_non_nullable
              as double,
      cardHeight: null == cardHeight
          ? _value.cardHeight
          : cardHeight // ignore: cast_nullable_to_non_nullable
              as double,
      cardWidth: null == cardWidth
          ? _value.cardWidth
          : cardWidth // ignore: cast_nullable_to_non_nullable
              as double,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as Key,
    ));
  }
}

/// @nodoc

class _$NewCardImpl implements _NewCard {
  _$NewCardImpl(
      {required this.card,
      required this.cardPostion,
      required this.cardRotaion,
      required this.cardHeight,
      required this.cardWidth,
      required this.isSelected,
      required this.key});

  @override
  final Fragment$CardFragmnet card;
  @override
  final (double, double) cardPostion;
  @override
  final double cardRotaion;
  @override
  final double cardHeight;
  @override
  final double cardWidth;
  @override
  final bool isSelected;
  @override
  final Key key;

  @override
  String toString() {
    return 'NewCard(card: $card, cardPostion: $cardPostion, cardRotaion: $cardRotaion, cardHeight: $cardHeight, cardWidth: $cardWidth, isSelected: $isSelected, key: $key)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewCardImpl &&
            (identical(other.card, card) || other.card == card) &&
            (identical(other.cardPostion, cardPostion) ||
                other.cardPostion == cardPostion) &&
            (identical(other.cardRotaion, cardRotaion) ||
                other.cardRotaion == cardRotaion) &&
            (identical(other.cardHeight, cardHeight) ||
                other.cardHeight == cardHeight) &&
            (identical(other.cardWidth, cardWidth) ||
                other.cardWidth == cardWidth) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected) &&
            (identical(other.key, key) || other.key == key));
  }

  @override
  int get hashCode => Object.hash(runtimeType, card, cardPostion, cardRotaion,
      cardHeight, cardWidth, isSelected, key);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewCardImplCopyWith<_$NewCardImpl> get copyWith =>
      __$$NewCardImplCopyWithImpl<_$NewCardImpl>(this, _$identity);
}

abstract class _NewCard implements NewCard {
  factory _NewCard(
      {required final Fragment$CardFragmnet card,
      required final (double, double) cardPostion,
      required final double cardRotaion,
      required final double cardHeight,
      required final double cardWidth,
      required final bool isSelected,
      required final Key key}) = _$NewCardImpl;

  @override
  Fragment$CardFragmnet get card;
  @override
  (double, double) get cardPostion;
  @override
  double get cardRotaion;
  @override
  double get cardHeight;
  @override
  double get cardWidth;
  @override
  bool get isSelected;
  @override
  Key get key;
  @override
  @JsonKey(ignore: true)
  _$$NewCardImplCopyWith<_$NewCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
