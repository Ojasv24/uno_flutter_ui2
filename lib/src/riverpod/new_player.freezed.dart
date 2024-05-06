// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_player.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NewPlayer {
  Fragment$PlayerFragment get playerInfo => throw _privateConstructorUsedError;
  (double, double) get postion => throw _privateConstructorUsedError;
  int get cardCount => throw _privateConstructorUsedError;
  IList<NewCard> get cards => throw _privateConstructorUsedError;
  bool get isVertical => throw _privateConstructorUsedError;
  Key get key => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $NewPlayerCopyWith<NewPlayer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewPlayerCopyWith<$Res> {
  factory $NewPlayerCopyWith(NewPlayer value, $Res Function(NewPlayer) then) =
      _$NewPlayerCopyWithImpl<$Res, NewPlayer>;
  @useResult
  $Res call(
      {Fragment$PlayerFragment playerInfo,
      (double, double) postion,
      int cardCount,
      IList<NewCard> cards,
      bool isVertical,
      Key key});
}

/// @nodoc
class _$NewPlayerCopyWithImpl<$Res, $Val extends NewPlayer>
    implements $NewPlayerCopyWith<$Res> {
  _$NewPlayerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerInfo = null,
    Object? postion = null,
    Object? cardCount = null,
    Object? cards = null,
    Object? isVertical = null,
    Object? key = null,
  }) {
    return _then(_value.copyWith(
      playerInfo: null == playerInfo
          ? _value.playerInfo
          : playerInfo // ignore: cast_nullable_to_non_nullable
              as Fragment$PlayerFragment,
      postion: null == postion
          ? _value.postion
          : postion // ignore: cast_nullable_to_non_nullable
              as (double, double),
      cardCount: null == cardCount
          ? _value.cardCount
          : cardCount // ignore: cast_nullable_to_non_nullable
              as int,
      cards: null == cards
          ? _value.cards
          : cards // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      isVertical: null == isVertical
          ? _value.isVertical
          : isVertical // ignore: cast_nullable_to_non_nullable
              as bool,
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as Key,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewPlayerImplCopyWith<$Res>
    implements $NewPlayerCopyWith<$Res> {
  factory _$$NewPlayerImplCopyWith(
          _$NewPlayerImpl value, $Res Function(_$NewPlayerImpl) then) =
      __$$NewPlayerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Fragment$PlayerFragment playerInfo,
      (double, double) postion,
      int cardCount,
      IList<NewCard> cards,
      bool isVertical,
      Key key});
}

/// @nodoc
class __$$NewPlayerImplCopyWithImpl<$Res>
    extends _$NewPlayerCopyWithImpl<$Res, _$NewPlayerImpl>
    implements _$$NewPlayerImplCopyWith<$Res> {
  __$$NewPlayerImplCopyWithImpl(
      _$NewPlayerImpl _value, $Res Function(_$NewPlayerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerInfo = null,
    Object? postion = null,
    Object? cardCount = null,
    Object? cards = null,
    Object? isVertical = null,
    Object? key = null,
  }) {
    return _then(_$NewPlayerImpl(
      playerInfo: null == playerInfo
          ? _value.playerInfo
          : playerInfo // ignore: cast_nullable_to_non_nullable
              as Fragment$PlayerFragment,
      postion: null == postion
          ? _value.postion
          : postion // ignore: cast_nullable_to_non_nullable
              as (double, double),
      cardCount: null == cardCount
          ? _value.cardCount
          : cardCount // ignore: cast_nullable_to_non_nullable
              as int,
      cards: null == cards
          ? _value.cards
          : cards // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      isVertical: null == isVertical
          ? _value.isVertical
          : isVertical // ignore: cast_nullable_to_non_nullable
              as bool,
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as Key,
    ));
  }
}

/// @nodoc

class _$NewPlayerImpl implements _NewPlayer {
  _$NewPlayerImpl(
      {required this.playerInfo,
      required this.postion,
      required this.cardCount,
      required this.cards,
      required this.isVertical,
      required this.key});

  @override
  final Fragment$PlayerFragment playerInfo;
  @override
  final (double, double) postion;
  @override
  final int cardCount;
  @override
  final IList<NewCard> cards;
  @override
  final bool isVertical;
  @override
  final Key key;

  @override
  String toString() {
    return 'NewPlayer(playerInfo: $playerInfo, postion: $postion, cardCount: $cardCount, cards: $cards, isVertical: $isVertical, key: $key)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewPlayerImpl &&
            (identical(other.playerInfo, playerInfo) ||
                other.playerInfo == playerInfo) &&
            (identical(other.postion, postion) || other.postion == postion) &&
            (identical(other.cardCount, cardCount) ||
                other.cardCount == cardCount) &&
            const DeepCollectionEquality().equals(other.cards, cards) &&
            (identical(other.isVertical, isVertical) ||
                other.isVertical == isVertical) &&
            (identical(other.key, key) || other.key == key));
  }

  @override
  int get hashCode => Object.hash(runtimeType, playerInfo, postion, cardCount,
      const DeepCollectionEquality().hash(cards), isVertical, key);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewPlayerImplCopyWith<_$NewPlayerImpl> get copyWith =>
      __$$NewPlayerImplCopyWithImpl<_$NewPlayerImpl>(this, _$identity);
}

abstract class _NewPlayer implements NewPlayer {
  factory _NewPlayer(
      {required final Fragment$PlayerFragment playerInfo,
      required final (double, double) postion,
      required final int cardCount,
      required final IList<NewCard> cards,
      required final bool isVertical,
      required final Key key}) = _$NewPlayerImpl;

  @override
  Fragment$PlayerFragment get playerInfo;
  @override
  (double, double) get postion;
  @override
  int get cardCount;
  @override
  IList<NewCard> get cards;
  @override
  bool get isVertical;
  @override
  Key get key;
  @override
  @JsonKey(ignore: true)
  _$$NewPlayerImplCopyWith<_$NewPlayerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
