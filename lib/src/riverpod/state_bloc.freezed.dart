// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'state_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RoomState {
  String get id => throw _privateConstructorUsedError;
  Fragment$PlayerFragment get playerName => throw _privateConstructorUsedError;
  IList<Fragment$PlayerFragment> get otherPlayers =>
      throw _privateConstructorUsedError;
  String? get winnerName => throw _privateConstructorUsedError;
  IList<NewCard> get topCard => throw _privateConstructorUsedError;
  String get lastColor => throw _privateConstructorUsedError;
  int get lastNumber => throw _privateConstructorUsedError;
  IList<NewPlayer> get players => throw _privateConstructorUsedError;
  IList<NewCard> get cards => throw _privateConstructorUsedError;
  String get currentPlayer => throw _privateConstructorUsedError;
  Enum$Direction get gameDirection => throw _privateConstructorUsedError;
  IList<Fragment$CardFragmnet> get validmoves =>
      throw _privateConstructorUsedError;
  int get pickCount => throw _privateConstructorUsedError;
  bool get requireChoose => throw _privateConstructorUsedError;
  bool get isFirstTap => throw _privateConstructorUsedError;
  int get cardOffset => throw _privateConstructorUsedError;
  Subscription$ListenState$roomState? get currentState =>
      throw _privateConstructorUsedError;
  Subscription$ListenState$roomState? get prevState =>
      throw _privateConstructorUsedError;
  bool get isGameStarted => throw _privateConstructorUsedError;
  IList<NewCard> get pickedCards => throw _privateConstructorUsedError;
  bool get wildCardPlayed => throw _privateConstructorUsedError;
  bool get playPopUpAnimation => throw _privateConstructorUsedError;
  AudioPlayer get audioPlayer => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RoomStateCopyWith<RoomState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomStateCopyWith<$Res> {
  factory $RoomStateCopyWith(RoomState value, $Res Function(RoomState) then) =
      _$RoomStateCopyWithImpl<$Res, RoomState>;
  @useResult
  $Res call(
      {String id,
      Fragment$PlayerFragment playerName,
      IList<Fragment$PlayerFragment> otherPlayers,
      String? winnerName,
      IList<NewCard> topCard,
      String lastColor,
      int lastNumber,
      IList<NewPlayer> players,
      IList<NewCard> cards,
      String currentPlayer,
      Enum$Direction gameDirection,
      IList<Fragment$CardFragmnet> validmoves,
      int pickCount,
      bool requireChoose,
      bool isFirstTap,
      int cardOffset,
      Subscription$ListenState$roomState? currentState,
      Subscription$ListenState$roomState? prevState,
      bool isGameStarted,
      IList<NewCard> pickedCards,
      bool wildCardPlayed,
      bool playPopUpAnimation,
      AudioPlayer audioPlayer});
}

/// @nodoc
class _$RoomStateCopyWithImpl<$Res, $Val extends RoomState>
    implements $RoomStateCopyWith<$Res> {
  _$RoomStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? playerName = null,
    Object? otherPlayers = null,
    Object? winnerName = freezed,
    Object? topCard = null,
    Object? lastColor = null,
    Object? lastNumber = null,
    Object? players = null,
    Object? cards = null,
    Object? currentPlayer = null,
    Object? gameDirection = null,
    Object? validmoves = null,
    Object? pickCount = null,
    Object? requireChoose = null,
    Object? isFirstTap = null,
    Object? cardOffset = null,
    Object? currentState = freezed,
    Object? prevState = freezed,
    Object? isGameStarted = null,
    Object? pickedCards = null,
    Object? wildCardPlayed = null,
    Object? playPopUpAnimation = null,
    Object? audioPlayer = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      playerName: null == playerName
          ? _value.playerName
          : playerName // ignore: cast_nullable_to_non_nullable
              as Fragment$PlayerFragment,
      otherPlayers: null == otherPlayers
          ? _value.otherPlayers
          : otherPlayers // ignore: cast_nullable_to_non_nullable
              as IList<Fragment$PlayerFragment>,
      winnerName: freezed == winnerName
          ? _value.winnerName
          : winnerName // ignore: cast_nullable_to_non_nullable
              as String?,
      topCard: null == topCard
          ? _value.topCard
          : topCard // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      lastColor: null == lastColor
          ? _value.lastColor
          : lastColor // ignore: cast_nullable_to_non_nullable
              as String,
      lastNumber: null == lastNumber
          ? _value.lastNumber
          : lastNumber // ignore: cast_nullable_to_non_nullable
              as int,
      players: null == players
          ? _value.players
          : players // ignore: cast_nullable_to_non_nullable
              as IList<NewPlayer>,
      cards: null == cards
          ? _value.cards
          : cards // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      currentPlayer: null == currentPlayer
          ? _value.currentPlayer
          : currentPlayer // ignore: cast_nullable_to_non_nullable
              as String,
      gameDirection: null == gameDirection
          ? _value.gameDirection
          : gameDirection // ignore: cast_nullable_to_non_nullable
              as Enum$Direction,
      validmoves: null == validmoves
          ? _value.validmoves
          : validmoves // ignore: cast_nullable_to_non_nullable
              as IList<Fragment$CardFragmnet>,
      pickCount: null == pickCount
          ? _value.pickCount
          : pickCount // ignore: cast_nullable_to_non_nullable
              as int,
      requireChoose: null == requireChoose
          ? _value.requireChoose
          : requireChoose // ignore: cast_nullable_to_non_nullable
              as bool,
      isFirstTap: null == isFirstTap
          ? _value.isFirstTap
          : isFirstTap // ignore: cast_nullable_to_non_nullable
              as bool,
      cardOffset: null == cardOffset
          ? _value.cardOffset
          : cardOffset // ignore: cast_nullable_to_non_nullable
              as int,
      currentState: freezed == currentState
          ? _value.currentState
          : currentState // ignore: cast_nullable_to_non_nullable
              as Subscription$ListenState$roomState?,
      prevState: freezed == prevState
          ? _value.prevState
          : prevState // ignore: cast_nullable_to_non_nullable
              as Subscription$ListenState$roomState?,
      isGameStarted: null == isGameStarted
          ? _value.isGameStarted
          : isGameStarted // ignore: cast_nullable_to_non_nullable
              as bool,
      pickedCards: null == pickedCards
          ? _value.pickedCards
          : pickedCards // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      wildCardPlayed: null == wildCardPlayed
          ? _value.wildCardPlayed
          : wildCardPlayed // ignore: cast_nullable_to_non_nullable
              as bool,
      playPopUpAnimation: null == playPopUpAnimation
          ? _value.playPopUpAnimation
          : playPopUpAnimation // ignore: cast_nullable_to_non_nullable
              as bool,
      audioPlayer: null == audioPlayer
          ? _value.audioPlayer
          : audioPlayer // ignore: cast_nullable_to_non_nullable
              as AudioPlayer,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomStateImplCopyWith<$Res>
    implements $RoomStateCopyWith<$Res> {
  factory _$$RoomStateImplCopyWith(
          _$RoomStateImpl value, $Res Function(_$RoomStateImpl) then) =
      __$$RoomStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      Fragment$PlayerFragment playerName,
      IList<Fragment$PlayerFragment> otherPlayers,
      String? winnerName,
      IList<NewCard> topCard,
      String lastColor,
      int lastNumber,
      IList<NewPlayer> players,
      IList<NewCard> cards,
      String currentPlayer,
      Enum$Direction gameDirection,
      IList<Fragment$CardFragmnet> validmoves,
      int pickCount,
      bool requireChoose,
      bool isFirstTap,
      int cardOffset,
      Subscription$ListenState$roomState? currentState,
      Subscription$ListenState$roomState? prevState,
      bool isGameStarted,
      IList<NewCard> pickedCards,
      bool wildCardPlayed,
      bool playPopUpAnimation,
      AudioPlayer audioPlayer});
}

/// @nodoc
class __$$RoomStateImplCopyWithImpl<$Res>
    extends _$RoomStateCopyWithImpl<$Res, _$RoomStateImpl>
    implements _$$RoomStateImplCopyWith<$Res> {
  __$$RoomStateImplCopyWithImpl(
      _$RoomStateImpl _value, $Res Function(_$RoomStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? playerName = null,
    Object? otherPlayers = null,
    Object? winnerName = freezed,
    Object? topCard = null,
    Object? lastColor = null,
    Object? lastNumber = null,
    Object? players = null,
    Object? cards = null,
    Object? currentPlayer = null,
    Object? gameDirection = null,
    Object? validmoves = null,
    Object? pickCount = null,
    Object? requireChoose = null,
    Object? isFirstTap = null,
    Object? cardOffset = null,
    Object? currentState = freezed,
    Object? prevState = freezed,
    Object? isGameStarted = null,
    Object? pickedCards = null,
    Object? wildCardPlayed = null,
    Object? playPopUpAnimation = null,
    Object? audioPlayer = null,
  }) {
    return _then(_$RoomStateImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      playerName: null == playerName
          ? _value.playerName
          : playerName // ignore: cast_nullable_to_non_nullable
              as Fragment$PlayerFragment,
      otherPlayers: null == otherPlayers
          ? _value.otherPlayers
          : otherPlayers // ignore: cast_nullable_to_non_nullable
              as IList<Fragment$PlayerFragment>,
      winnerName: freezed == winnerName
          ? _value.winnerName
          : winnerName // ignore: cast_nullable_to_non_nullable
              as String?,
      topCard: null == topCard
          ? _value.topCard
          : topCard // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      lastColor: null == lastColor
          ? _value.lastColor
          : lastColor // ignore: cast_nullable_to_non_nullable
              as String,
      lastNumber: null == lastNumber
          ? _value.lastNumber
          : lastNumber // ignore: cast_nullable_to_non_nullable
              as int,
      players: null == players
          ? _value.players
          : players // ignore: cast_nullable_to_non_nullable
              as IList<NewPlayer>,
      cards: null == cards
          ? _value.cards
          : cards // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      currentPlayer: null == currentPlayer
          ? _value.currentPlayer
          : currentPlayer // ignore: cast_nullable_to_non_nullable
              as String,
      gameDirection: null == gameDirection
          ? _value.gameDirection
          : gameDirection // ignore: cast_nullable_to_non_nullable
              as Enum$Direction,
      validmoves: null == validmoves
          ? _value.validmoves
          : validmoves // ignore: cast_nullable_to_non_nullable
              as IList<Fragment$CardFragmnet>,
      pickCount: null == pickCount
          ? _value.pickCount
          : pickCount // ignore: cast_nullable_to_non_nullable
              as int,
      requireChoose: null == requireChoose
          ? _value.requireChoose
          : requireChoose // ignore: cast_nullable_to_non_nullable
              as bool,
      isFirstTap: null == isFirstTap
          ? _value.isFirstTap
          : isFirstTap // ignore: cast_nullable_to_non_nullable
              as bool,
      cardOffset: null == cardOffset
          ? _value.cardOffset
          : cardOffset // ignore: cast_nullable_to_non_nullable
              as int,
      currentState: freezed == currentState
          ? _value.currentState
          : currentState // ignore: cast_nullable_to_non_nullable
              as Subscription$ListenState$roomState?,
      prevState: freezed == prevState
          ? _value.prevState
          : prevState // ignore: cast_nullable_to_non_nullable
              as Subscription$ListenState$roomState?,
      isGameStarted: null == isGameStarted
          ? _value.isGameStarted
          : isGameStarted // ignore: cast_nullable_to_non_nullable
              as bool,
      pickedCards: null == pickedCards
          ? _value.pickedCards
          : pickedCards // ignore: cast_nullable_to_non_nullable
              as IList<NewCard>,
      wildCardPlayed: null == wildCardPlayed
          ? _value.wildCardPlayed
          : wildCardPlayed // ignore: cast_nullable_to_non_nullable
              as bool,
      playPopUpAnimation: null == playPopUpAnimation
          ? _value.playPopUpAnimation
          : playPopUpAnimation // ignore: cast_nullable_to_non_nullable
              as bool,
      audioPlayer: null == audioPlayer
          ? _value.audioPlayer
          : audioPlayer // ignore: cast_nullable_to_non_nullable
              as AudioPlayer,
    ));
  }
}

/// @nodoc

class _$RoomStateImpl implements _RoomState {
  _$RoomStateImpl(
      {required this.id,
      required this.playerName,
      required this.otherPlayers,
      required this.winnerName,
      required this.topCard,
      required this.lastColor,
      required this.lastNumber,
      required this.players,
      required this.cards,
      required this.currentPlayer,
      required this.gameDirection,
      required this.validmoves,
      required this.pickCount,
      required this.requireChoose,
      required this.isFirstTap,
      required this.cardOffset,
      required this.currentState,
      required this.prevState,
      required this.isGameStarted,
      required this.pickedCards,
      required this.wildCardPlayed,
      required this.playPopUpAnimation,
      required this.audioPlayer});

  @override
  final String id;
  @override
  final Fragment$PlayerFragment playerName;
  @override
  final IList<Fragment$PlayerFragment> otherPlayers;
  @override
  final String? winnerName;
  @override
  final IList<NewCard> topCard;
  @override
  final String lastColor;
  @override
  final int lastNumber;
  @override
  final IList<NewPlayer> players;
  @override
  final IList<NewCard> cards;
  @override
  final String currentPlayer;
  @override
  final Enum$Direction gameDirection;
  @override
  final IList<Fragment$CardFragmnet> validmoves;
  @override
  final int pickCount;
  @override
  final bool requireChoose;
  @override
  final bool isFirstTap;
  @override
  final int cardOffset;
  @override
  final Subscription$ListenState$roomState? currentState;
  @override
  final Subscription$ListenState$roomState? prevState;
  @override
  final bool isGameStarted;
  @override
  final IList<NewCard> pickedCards;
  @override
  final bool wildCardPlayed;
  @override
  final bool playPopUpAnimation;
  @override
  final AudioPlayer audioPlayer;

  @override
  String toString() {
    return 'RoomState(id: $id, playerName: $playerName, otherPlayers: $otherPlayers, winnerName: $winnerName, topCard: $topCard, lastColor: $lastColor, lastNumber: $lastNumber, players: $players, cards: $cards, currentPlayer: $currentPlayer, gameDirection: $gameDirection, validmoves: $validmoves, pickCount: $pickCount, requireChoose: $requireChoose, isFirstTap: $isFirstTap, cardOffset: $cardOffset, currentState: $currentState, prevState: $prevState, isGameStarted: $isGameStarted, pickedCards: $pickedCards, wildCardPlayed: $wildCardPlayed, playPopUpAnimation: $playPopUpAnimation, audioPlayer: $audioPlayer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomStateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.playerName, playerName) ||
                other.playerName == playerName) &&
            const DeepCollectionEquality()
                .equals(other.otherPlayers, otherPlayers) &&
            (identical(other.winnerName, winnerName) ||
                other.winnerName == winnerName) &&
            const DeepCollectionEquality().equals(other.topCard, topCard) &&
            (identical(other.lastColor, lastColor) ||
                other.lastColor == lastColor) &&
            (identical(other.lastNumber, lastNumber) ||
                other.lastNumber == lastNumber) &&
            const DeepCollectionEquality().equals(other.players, players) &&
            const DeepCollectionEquality().equals(other.cards, cards) &&
            (identical(other.currentPlayer, currentPlayer) ||
                other.currentPlayer == currentPlayer) &&
            (identical(other.gameDirection, gameDirection) ||
                other.gameDirection == gameDirection) &&
            const DeepCollectionEquality()
                .equals(other.validmoves, validmoves) &&
            (identical(other.pickCount, pickCount) ||
                other.pickCount == pickCount) &&
            (identical(other.requireChoose, requireChoose) ||
                other.requireChoose == requireChoose) &&
            (identical(other.isFirstTap, isFirstTap) ||
                other.isFirstTap == isFirstTap) &&
            (identical(other.cardOffset, cardOffset) ||
                other.cardOffset == cardOffset) &&
            (identical(other.currentState, currentState) ||
                other.currentState == currentState) &&
            (identical(other.prevState, prevState) ||
                other.prevState == prevState) &&
            (identical(other.isGameStarted, isGameStarted) ||
                other.isGameStarted == isGameStarted) &&
            const DeepCollectionEquality()
                .equals(other.pickedCards, pickedCards) &&
            (identical(other.wildCardPlayed, wildCardPlayed) ||
                other.wildCardPlayed == wildCardPlayed) &&
            (identical(other.playPopUpAnimation, playPopUpAnimation) ||
                other.playPopUpAnimation == playPopUpAnimation) &&
            (identical(other.audioPlayer, audioPlayer) ||
                other.audioPlayer == audioPlayer));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        playerName,
        const DeepCollectionEquality().hash(otherPlayers),
        winnerName,
        const DeepCollectionEquality().hash(topCard),
        lastColor,
        lastNumber,
        const DeepCollectionEquality().hash(players),
        const DeepCollectionEquality().hash(cards),
        currentPlayer,
        gameDirection,
        const DeepCollectionEquality().hash(validmoves),
        pickCount,
        requireChoose,
        isFirstTap,
        cardOffset,
        currentState,
        prevState,
        isGameStarted,
        const DeepCollectionEquality().hash(pickedCards),
        wildCardPlayed,
        playPopUpAnimation,
        audioPlayer
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomStateImplCopyWith<_$RoomStateImpl> get copyWith =>
      __$$RoomStateImplCopyWithImpl<_$RoomStateImpl>(this, _$identity);
}

abstract class _RoomState implements RoomState {
  factory _RoomState(
      {required final String id,
      required final Fragment$PlayerFragment playerName,
      required final IList<Fragment$PlayerFragment> otherPlayers,
      required final String? winnerName,
      required final IList<NewCard> topCard,
      required final String lastColor,
      required final int lastNumber,
      required final IList<NewPlayer> players,
      required final IList<NewCard> cards,
      required final String currentPlayer,
      required final Enum$Direction gameDirection,
      required final IList<Fragment$CardFragmnet> validmoves,
      required final int pickCount,
      required final bool requireChoose,
      required final bool isFirstTap,
      required final int cardOffset,
      required final Subscription$ListenState$roomState? currentState,
      required final Subscription$ListenState$roomState? prevState,
      required final bool isGameStarted,
      required final IList<NewCard> pickedCards,
      required final bool wildCardPlayed,
      required final bool playPopUpAnimation,
      required final AudioPlayer audioPlayer}) = _$RoomStateImpl;

  @override
  String get id;
  @override
  Fragment$PlayerFragment get playerName;
  @override
  IList<Fragment$PlayerFragment> get otherPlayers;
  @override
  String? get winnerName;
  @override
  IList<NewCard> get topCard;
  @override
  String get lastColor;
  @override
  int get lastNumber;
  @override
  IList<NewPlayer> get players;
  @override
  IList<NewCard> get cards;
  @override
  String get currentPlayer;
  @override
  Enum$Direction get gameDirection;
  @override
  IList<Fragment$CardFragmnet> get validmoves;
  @override
  int get pickCount;
  @override
  bool get requireChoose;
  @override
  bool get isFirstTap;
  @override
  int get cardOffset;
  @override
  Subscription$ListenState$roomState? get currentState;
  @override
  Subscription$ListenState$roomState? get prevState;
  @override
  bool get isGameStarted;
  @override
  IList<NewCard> get pickedCards;
  @override
  bool get wildCardPlayed;
  @override
  bool get playPopUpAnimation;
  @override
  AudioPlayer get audioPlayer;
  @override
  @JsonKey(ignore: true)
  _$$RoomStateImplCopyWith<_$RoomStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
