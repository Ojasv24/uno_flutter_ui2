import 'dart:math';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/riverpod/new_card.dart';
import 'package:uno_flutter_ui2/src/riverpod/new_player.dart';

part 'state_bloc.freezed.dart';
part 'state_bloc.g.dart';

@freezed
class RoomState with _$RoomState {
  factory RoomState({
    required String id,
    required Fragment$PlayerFragment playerName,
    required Fragment$PlayerFragment winnerName,
    required IList<NewCard> topCard,
    required String lastColor,
    required int lastNumber,
    required IList<NewPlayer> players,
    required IList<NewCard> cards,
    required String currentPlayer,
    required Enum$Direction gameDirection,
    required IList<Fragment$CardFragmnet> validmoves,
    required int pickCount,
    required bool requireChoose,
    required bool isFirstTap,
    required int cardOffset,
  }) = _RoomState;
}

@riverpod
class RoomStateBloc extends _$RoomStateBloc {
  static const screenHeight = 1080;
  static const screenWidth = 1920;

  // Player Cards Orginal Values
  final playerCardHeight = 240.0;
  final double playerCardCenterX = screenHeight - 250;
  final double playerCardCenterY = screenWidth / 2 - 50;
  final offset = 50.0;
  final double playerCardRotation = 0;
  // Cetner Cards Orginal Values
  final centerCardHeight = 220.0;
  final centerCardY = screenWidth / 2 - 130;
  final centerCardX = screenHeight / 2 - 150;

  @override
  RoomState build() {
    // startGame();
    return RoomState(
      id: '',
      playerName: Fragment$PlayerFragment(
        name: '',
        cardCount: 0,
      ),
      winnerName: Fragment$PlayerFragment(
        cardCount: 0,
        name: '',
      ),
      topCard: <NewCard>[].lock,
      lastColor: '',
      lastNumber: 0,
      players: [
        NewPlayer(
          cardCount: 8,
          playerInfo: Fragment$PlayerFragment(
            name: '',
            cardCount: 0,
          ),
          isVertical: true,
          postion: (1080 / 2 - 50, 160),
          key: GlobalKey(),
          cards: <NewCard>[].lock,
        ),
      ].lock,
      cards: <NewCard>[].lock,
      currentPlayer: '',
      gameDirection: Enum$Direction.$unknown,
      validmoves: <Fragment$CardFragmnet>[].lock,
      pickCount: 0,
      requireChoose: false,
      isFirstTap: false,
      cardOffset: 0,
    );
  }

  void startGame() {
    state = state.copyWith(
      topCard: [
        NewCard(
          key: GlobalKey(),
          card: Fragment$CardFragmnet(
            color: Enum$Color.RED,
            id: '1',
            number: '2',
            cardType: Enum$CardType.$unknown,
          ),
          cardPostion: (centerCardX, centerCardY),
          cardRotaion: playerCardRotation,
          cardHeight: centerCardHeight,
          isSelected: false,
        )
      ].lock,
      playerName: Fragment$PlayerFragment(
        name: 'Ojasv',
        cardCount: 8,
      ),
      // players: [].lock
    );

    firstTimeSetCards();
    setOtherPlayerCards(state.players[0]);
  }

  void firstTimeSetCards() {
    List<NewCard> cards = [];
    const cardlen = 18;
    for (int i = 0; i < cardlen; i++) {
      cards.add(NewCard(
        key: GlobalKey(),
        card: Fragment$CardFragmnet(
          color: Enum$Color.RED,
          id: i.toString(),
          number: '2',
          cardType: Enum$CardType.NUMBER_CARD,
        ),
        cardPostion: (0, 0),
        // cardPostion: (200, 200),
        cardRotaion: 0,
        cardHeight: playerCardHeight,
        isSelected: false,
      ));
    }
    state = state.copyWith(
      cards: cards.lock,
    );
    resetCardPosition();
  }

  void shiftLeftCards() {
    if (state.cards.length <= 15 ||
        state.cardOffset > (state.cards.length - 15)) {
      print("Can't shift left");
      return;
    }
    state = state.copyWith(
      cardOffset: state.cardOffset + 1,
    );
    restPlayerCards();
  }

  void shiftRightCards() {
    if (state.cards.length <= 15 || state.cardOffset == 0) {
      print("Can't shift right");
      return;
    }
    state = state.copyWith(
      cardOffset: state.cardOffset - 1,
    );
    restPlayerCards();
  }

  void setOtherPlayerCards(NewPlayer player) {
    final players = state.players.remove(player);
    final cardsLen = player.cardCount;
    print(cardsLen);
    final List<(double, double)> cardPos = [];
    var startCardPos = (0.0, 0.0);
    if (player.isVertical) {
      startCardPos = (
        player.postion.$1 - (cardsLen / 2) * (offset - 10),
        player.postion.$2
      );
      for (int i = 0; i < cardsLen; i++) {
        cardPos.add((startCardPos.$1 + i * (offset - 10), startCardPos.$2));
      }
    } else {
      startCardPos = (
        player.postion.$1,
        player.postion.$2 + (cardsLen / 2) * (offset - 20)
      );
      for (int i = 0; i < cardsLen; i++) {
        cardPos.add((startCardPos.$1, startCardPos.$2 + i * (offset - 20)));
      }
    }
    List<NewCard> cards = [];
    if (player.cards.isEmpty) {
      for (int i = 0; i < cardsLen; i++) {
        cards.add(NewCard(
          key: GlobalKey(),
          card: Fragment$CardFragmnet(
            color: Enum$Color.BLUE,
            id: i.toString(),
            number: '5',
            cardType: Enum$CardType.NUMBER_CARD,
          ),
          cardPostion: cardPos[i],
          // cardPostion: (200, 200),
          cardRotaion: player.isVertical ? 0.25 : 0,
          cardHeight: 190,
          isSelected: false,
        ));
      }
    } else {
      for (int i = 0; i < cardsLen; i++) {
        cards.add(player.cards[i].copyWith(
          cardPostion: cardPos[i],
        ));
      }
    }
    player = player.copyWith(
      cards: cards.lock,
    );

    state = state.copyWith(players: players.add(player));
  }

  void removeCardsForOtherPlayer(NewPlayer player, Key key) {
    final card = player.cards.where((element) => element.key == key).first;
    final newPlayers = state.players.remove(player);
    final updatePlayer = player.copyWith(
        cards: player.cards.remove(card), cardCount: player.cardCount - 1);

    state = state.copyWith(
      players: newPlayers.add(updatePlayer),
      topCard: state.topCard.add(
        card.copyWith(
            isSelected: false,
            cardRotaion: atan((centerCardY - card.cardPostion.$2) /
                    (centerCardX - card.cardPostion.$1) *
                    -0.05) *
                0.25,
            cardPostion: (centerCardX + Random().nextInt(30), centerCardY),
            cardHeight: centerCardHeight,
            card: Fragment$CardFragmnet(
              color: Enum$Color.GREEN,
              id: card.card.id,
              number: card.card.number,
              cardType: Enum$CardType.NUMBER_CARD,
            )),
      ),
    );
    // print(state.players[0].cards.length);
    setOtherPlayerCards(updatePlayer);
  }

  void resetCardPosition() {
    final cardLen = state.cards.length;
    final startCardPos = cardLen <= 15
        ? (playerCardCenterX, playerCardCenterY - (cardLen / 2) * offset)
        : (playerCardCenterX, playerCardCenterY - (15 / 2) * offset);
    final endCardPos = (startCardPos.$1, startCardPos.$2 + (offset * 14));

    final noOfCardOverLapFromStart = cardLen - 15 - state.cardOffset;
    final noOfCardOverLapFromEnd = state.cardOffset;
    final cardPos = [];

    for (int i = 0; i < noOfCardOverLapFromStart; i++) {
      cardPos.add((startCardPos.$1, startCardPos.$2));
    }

    for (int i = 0;
        i < cardLen - noOfCardOverLapFromStart - noOfCardOverLapFromEnd;
        i++) {
      cardPos.add((startCardPos.$1, startCardPos.$2 + (offset * i)));
    }

    for (int i = 0; i < noOfCardOverLapFromEnd; i++) {
      cardPos.add((endCardPos.$1, endCardPos.$2));
    }

    state = state.copyWith(
      cards: state.cards
          .mapIndexedAndLast((index, item, isLast) =>
              item.copyWith(cardPostion: cardPos[index]))
          .toIList(),
    );
  }

  void restPlayerCards() {
    resetCardPosition();
    state = state.copyWith(
      cards: state.cards
          .mapIndexedAndLast((e, i, l) => i.copyWith(
              cardRotaion: playerCardRotation,
              cardHeight: playerCardHeight,
              isSelected: false))
          .toIList(),
      isFirstTap: false,
    );
  }

  void removeCard(Key key) {
    final card = state.cards.where((element) => element.key == key).first;
    state = state.copyWith(
      topCard: state.topCard.add(card.copyWith(
        isSelected: false,
        cardRotaion: atan((centerCardY - card.cardPostion.$2) /
            (centerCardX - card.cardPostion.$1) *
            -0.05),
        cardPostion: (centerCardX + Random().nextInt(30), centerCardY),
        cardHeight: centerCardHeight,
      )),
      cards: state.cards.remove(card),
    );
    restPlayerCards();
  }

  void makeBigForSelection(Key key) {
    final card = state.cards.where((element) => element.key == key).first;
    final cards = state.cards.toList();

    for (int i = 0; i < cards.length; i++) {
      if (cards[i].key == key) {
        cards[i] = cards[i].copyWith(
          cardHeight: 300,
          cardPostion: (card.cardPostion.$1 - 200, card.cardPostion.$2),
          isSelected: true,
        );
        if (i != 0) {
          cards[i - 1] = cards[i - 1].copyWith(
            cardHeight: 280,
            cardPostion: (
              cards[i - 1].cardPostion.$1 - 80,
              cards[i - 1].cardPostion.$2 - 30
            ),
            cardRotaion: cards[i - 1].cardRotaion - 0.03,
          );
        }

        state = state.copyWith(
          cards: cards.lock,
          isFirstTap: true,
        );
      }
    }
  }
}
