import 'dart:async';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/other_player_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/models/new_card.dart';
import 'package:uno_flutter_ui2/src/riverpod/models/new_player.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc_listen.dart';

import 'constants/center_cards_constants.dart';
import 'constants/main_player_cards_constants.dart';

part 'state_bloc.freezed.dart';
part 'state_bloc.g.dart';

@riverpod
Stream<Subscription$ListenState$roomState> listenState(
    ListenStateRef ref) async* {
  final client = ref.read(clientProvider);
  await for (final val in client.subscribe$ListenState()) {
    if (val.parsedData != null) {
      yield val.parsedData!.roomState;
    }
  }
}

@freezed
class RoomState with _$RoomState {
  factory RoomState({
    required String id,
    required Fragment$PlayerFragment playerName,
    required IList<Fragment$PlayerFragment> otherPlayers,
    required String? winnerName,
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
    required Subscription$ListenState$roomState? currentState,
    required Subscription$ListenState$roomState? prevState,
    required bool isGameStarted,
    required IList<NewCard> pickedCards,
    required bool wildCardPlayed,
    required bool playPopUpAnimation,
    required AudioPlayer audioPlayer,
  }) = _RoomState;
}

@riverpod
class RoomStateBloc extends _$RoomStateBloc {
  @override
  RoomState build() {
    // startGame();
    noob();
    return RoomState(
      id: '',
      playerName: Fragment$PlayerFragment(
        name: '',
        cardCount: 0,
      ),
      winnerName: null,
      topCard: <NewCard>[].lock,
      lastColor: '',
      lastNumber: 0,
      players: <NewPlayer>[].lock,
      cards: <NewCard>[].lock,
      currentPlayer: '1',
      gameDirection: Enum$Direction.$unknown,
      validmoves: <Fragment$CardFragmnet>[].lock,
      pickCount: 0,
      requireChoose: false,
      isFirstTap: false,
      cardOffset: 0,
      currentState: null,
      prevState: null,
      isGameStarted: false,
      pickedCards: <NewCard>[].lock,
      wildCardPlayed: false,
      playPopUpAnimation: false,
      otherPlayers: <Fragment$PlayerFragment>[].lock,
      audioPlayer: AudioPlayer(),
    );
  }

  void firstTimeSetCards(Subscription$ListenState$roomState$state gameState) {
    state.audioPlayer.play(AssetSource('game_starting.mp3'));
    List<NewCard> cards = [];
    final cardlen = gameState.cards.length;
    for (int i = 0; i < cardlen; i++) {
      final mcard = gameState.cards[i];
      cards.add(NewCard(
        key: GlobalKey(),
        card: Fragment$CardFragmnet(
          color: mcard.color,
          id: mcard.id,
          number: mcard.number,
          cardType: mcard.cardType,
        ),
        cardPostion: (0, 0),
        // cardPostion: (200, 200),
        cardRotaion: 0,
        cardHeight: playerCardHeight,
        isSelected: false,
        cardWidth: playerCardWidth,
      ));
    }
    state = state.copyWith(
      cards: cards.lock,
      validmoves: gameState.validmoves.toIList(),
    );
    resetCardPosition();
    validCardPosition(gameState.validmoves.toIList());
  }

  void shiftLeftCards() {
    if (state.cards.length <= 15 ||
        state.cardOffset > (state.cards.length - 15)) {
      return;
    }
    state = state.copyWith(
      cardOffset: state.cardOffset + 1,
    );
    restPlayerCards();
  }

  void shiftRightCards() {
    if (state.cards.length <= 15 || state.cardOffset == 0) {
      return;
    }
    state = state.copyWith(
      cardOffset: state.cardOffset - 1,
    );
    restPlayerCards();
  }

  void setOtherPlayerCards(NewPlayer player) {
    final newPlayer = player;
    final cardsLen = newPlayer.cardCount;
    final List<(double, double)> cardPos = [];
    var startCardPos = (0.0, 0.0);

    if (newPlayer.isVertical) {
      startCardPos = cardsLen <= 8
          ? (
              newPlayer.postion.$1 - (cardsLen / 2) * (offset - 10),
              newPlayer.postion.$2
            )
          : (
              newPlayer.postion.$1 - (8 / 2) * (offset - 10),
              newPlayer.postion.$2
            );
      for (int i = 0; i < cardsLen; i++) {
        if (i + 1 >= 8) {
          cardPos.add((startCardPos.$1 + (7 * (offset - 10)), startCardPos.$2));
          continue;
        }
        cardPos.add((startCardPos.$1 + i * (offset - 10), startCardPos.$2));
      }
    } else {
      startCardPos = cardsLen <= 8
          ? (
              newPlayer.postion.$1,
              newPlayer.postion.$2 - (cardsLen / 2) * (offset - 10),
            )
          : (
              newPlayer.postion.$1,
              newPlayer.postion.$2 - (8 / 2) * (offset - 10)
            );
      for (int i = 0; i < cardsLen; i++) {
        if (i + 1 >= 8) {
          cardPos.add((startCardPos.$1, startCardPos.$2 + 7 * (offset - 10)));
          continue;
        }
        cardPos.add((startCardPos.$1, startCardPos.$2 + i * (offset - 10)));
      }
    }
    List<NewCard> cards = [];
    if (newPlayer.cards.isEmpty) {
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
          cardRotaion: newPlayer.isVertical ? -0.25 : 0,
          cardHeight: otherPlayerCardHeight,
          cardWidth: otherPlayerCardWidth,
          isSelected: false,
        ));
      }
    } else if (newPlayer.cards.length < cardsLen) {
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
          cardRotaion: newPlayer.isVertical ? -0.25 : 0,
          cardHeight: otherPlayerCardHeight,
          cardWidth: otherPlayerCardWidth,
          isSelected: false,
        ));
      }
    } else {
      for (int i = 0; i < cardsLen; i++) {
        cards.add(newPlayer.cards[i].copyWith(
          cardPostion: cardPos[i],
          cardRotaion: newPlayer.isVertical ? -0.25 : 0,
          cardHeight: otherPlayerCardHeight,
          cardWidth: otherPlayerCardWidth,
        ));
      }
    }
    state = state.copyWith(
      players: state.players.updateById(
        [newPlayer.copyWith(cards: cards.lock)],
        (item) => item.key,
      ),
    );
  }

  NewPlayer getPlayerUsingName(String name) {
    return state.players
        .where((element) => element.playerInfo.name == name)
        .first;
  }

  void removeCardsForOtherPlayer(
      NewPlayer player, Fragment$CardFragmnet aCard) {
    state.audioPlayer.play(AssetSource('placing_card.mp3'));
    final card = player.cards.elementAt(Random().nextInt(player.cardCount));
    final updatePlayer = player.copyWith(
        cards: player.cards.remove(card), cardCount: player.cardCount - 1);

    state = state.copyWith(
      players: state.players.updateById([updatePlayer], (item) => item.key),
      topCard: state.topCard.add(
        card.copyWith(
            isSelected: false,
            cardRotaion: atan((centerCardY - card.cardPostion.$2) /
                (centerCardX - card.cardPostion.$1) *
                -0.05),
            cardPostion: (centerCardX + Random().nextInt(30), centerCardY),
            cardHeight: centerCardHeight,
            cardWidth: centerCardWidth,
            card: aCard),
      ),
    );
    setOtherPlayerCards(updatePlayer);
  }

  void addCardsForPlayer(NewPlayer player, int cardCount) {
    state = state.copyWith(
        players: state.players.updateById(
            [player.copyWith(cardCount: cardCount)], (item) => item.key));

    setOtherPlayerCards(player);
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
              cardWidth: playerCardWidth,
              isSelected: false))
          .toIList(),
      isFirstTap: false,
    );
  }

  void removeCard(Key key) {
    state.audioPlayer.play(AssetSource('placing_card.mp3'));
    final card = state.cards.where((element) => element.key == key).first;
    state = state.copyWith(
      topCard: state.topCard.add(card.copyWith(
        isSelected: false,
        cardRotaion: atan((centerCardY - card.cardPostion.$2) /
            (centerCardX - card.cardPostion.$1) *
            -0.05),
        cardPostion: (centerCardX + Random().nextInt(30), centerCardY),
        cardHeight: centerCardHeight,
        cardWidth: centerCardWidth,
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
          cardHeight: growMainCardHeight,
          cardWidth: growMainCardWidth,
          cardPostion: (card.cardPostion.$1 - 200, card.cardPostion.$2),
          isSelected: true,
        );
        if (i != 0) {
          cards[i - 1] = cards[i - 1].copyWith(
            cardHeight: growSecondcardHeight,
            cardWidth: growSecondcardWidth,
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

  bool isCardAllowedToPlayed(String cardID) {
    final currentState = state.currentState;

    if (currentState == null) {
      return false;
    }

    final currentPlayer = getWhichPlayerTurnName(currentState.state!);
    if (!getIsMyMove(currentPlayer)) {
      return false;
    }

    final validMoves = currentState.state!.validmoves
        .where((element) => element.id == cardID)
        .toList();
    if (validMoves.isEmpty && !currentState.state!.requireChoose) {
      return false;
    }
    return true;
  }

  bool myTurn() {
    final currentState = state.currentState;

    if (currentState == null) {
      return false;
    }

    final currentPlayer = getWhichPlayerTurnName(currentState.state!);
    if (!getIsMyMove(currentPlayer)) {
      return false;
    }
    return true;
  }

  bool myTurnINPrevious() {
    final prevState = state.prevState;

    if (prevState == null) {
      return false;
    }

    final currentPlayer = getWhichPlayerTurnName(prevState.state!);
    if (!getIsMyMove(currentPlayer)) {
      return false;
    }
    return true;
  }

  bool myTurnForOtherPlayers(NewPlayer player) {
    final currentState = state.currentState;

    if (currentState == null) {
      return false;
    }

    final currentPlayer = getWhichPlayerTurnName(currentState.state!);
    if (getIsMyMove(currentPlayer)) {
      return false;
    }
    if (player.key != getPlayerUsingName(currentPlayer).key) {
      return false;
    }
    return true;
  }

  void pickCards(List<Fragment$CardFragmnet> cards) {
    state.audioPlayer.play(AssetSource('pick_card.mp3'));
    if (cards.length > 2) {
      playPickUmUPSound();
    }
    for (final card in cards) {
      NewCard newCard = NewCard(
        key: GlobalKey(),
        card: card,
        cardPostion: (300, 500),
        cardRotaion:
            atan((playerCardCenterY - 500) / (playerCardCenterX - 300) * -0.05),
        cardHeight: playerCardHeight,
        cardWidth: playerCardWidth,
        isSelected: false,
      );
      state = state.copyWith(pickedCards: state.pickedCards.add(newCard));
    }

    for (var i = 0; i < state.pickedCards.length; i++) {
      final card = state.pickedCards[i];
      final cardLen = state.cards.length;
      final startCardPos = cardLen <= 15
          ? (playerCardCenterX, playerCardCenterY + (cardLen / 2) * offset)
          : (playerCardCenterX, playerCardCenterY + (15 / 2) * offset);
      if (i == 0) {
        Future.delayed(const Duration(milliseconds: 20), () {
          state = state.copyWith(
            pickedCards: state.pickedCards.map((e) {
              if (e.key == card.key) {
                // Move this card to the target position (playerCardCenterX, playerCardCenterY)
                return e.copyWith(
                  cardPostion: startCardPos,
                );
              }
              return e;
            }).toIList(),
          );
        });
      } else {
        Future.delayed(Duration(milliseconds: i * 150), () {
          state = state.copyWith(
            pickedCards: state.pickedCards.map((e) {
              if (e.key == card.key) {
                return e.copyWith(
                  cardPostion: startCardPos,
                );
              }
              return e;
            }).toIList(),
          );
        });
      }
    }
    Future.delayed(const Duration(milliseconds: 200), () {
      state = state.copyWith(
        cards: state.cards.addAll(state.pickedCards),
        pickedCards: <NewCard>[].lock,
      );
      restPlayerCards();
    });
  }

  void pickOtherPlayerCards(int noOfCards, NewPlayer player) {
    state.audioPlayer.play(AssetSource('pick_card.mp3'));
    if (noOfCards > 2) {
      playPickUmUPSound();
    }
    for (int i = 0; i < noOfCards; i++) {
      NewCard newCard = NewCard(
        key: GlobalKey(),
        card: Fragment$CardFragmnet(
          color: Enum$Color.BLUE,
          id: "6",
          number: "5",
          cardType: Enum$CardType.NUMBER_CARD,
        ),
        cardPostion: (300, 500),
        cardRotaion:
            atan((player.postion.$2 - 500) / (player.postion.$1 - 300) * -0.05),
        cardHeight: otherPlayerCardHeight,
        cardWidth: otherPlayerCardWidth,
        isSelected: false,
      );
      state = state.copyWith(pickedCards: state.pickedCards.add(newCard));
    }

    for (var i = 0; i < state.pickedCards.length; i++) {
      final card = state.pickedCards[i];
      final cardsLen = player.cardCount;
      (double, double) startCardPos;
      if (player.isVertical) {
        startCardPos = cardsLen <= 8
            ? (
                player.postion.$1 - (cardsLen / 2) * (offset - 10),
                player.postion.$2
              )
            : (player.postion.$1 - (8 / 2) * (offset - 10), player.postion.$2);
      } else {
        startCardPos = cardsLen <= 8
            ? (
                player.postion.$1,
                player.postion.$2 - (cardsLen / 2) * (offset - 10),
              )
            : (player.postion.$1, player.postion.$2 - (8 / 2) * (offset - 10));
      }
      if (i == 0) {
        Future.delayed(const Duration(milliseconds: 20), () {
          state = state.copyWith(
            pickedCards: state.pickedCards.map((e) {
              if (e.key == card.key) {
                return e.copyWith(
                  cardPostion: (
                    startCardPos.$1,
                    player.cardCount <= 8
                        ? startCardPos.$2 + player.cardCount * (offset - 20)
                        : startCardPos.$2 + 7 * (offset - 20)
                  ),
                );
              }
              return e;
            }).toIList(),
          );
        });
      } else {
        Future.delayed(Duration(milliseconds: i * 150), () {
          state = state.copyWith(
            pickedCards: state.pickedCards.map((e) {
              if (e.key == card.key) {
                return e.copyWith(
                  cardPostion: (
                    startCardPos.$1,
                    player.cardCount <= 8
                        ? startCardPos.$2 + player.cardCount * (offset - 20)
                        : startCardPos.$2 + 7 * (offset - 20)
                  ),
                );
              }
              return e;
            }).toIList(),
          );
        });
      }
    }
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(
        players: state.players.map((e) {
          if (e.key == player.key) {
            return e.copyWith(
                cardCount: e.cardCount + noOfCards,
                cards: player.cards.addAll(state.pickedCards));
          }
          return e;
        }).toIList(),
        pickedCards: <NewCard>[].lock,
      );
      setOtherPlayerCards(
          state.players.where((e) => e.key == player.key).first);
    });
  }

  void pickedCardRequiredChoose(Fragment$CardFragmnet card) {
    state.audioPlayer.play(AssetSource('pick_card.mp3'));
    NewCard newCard = NewCard(
      key: GlobalKey(),
      card: card,
      cardPostion: (300, 500),
      cardRotaion: atan((centerCardY - 500) / (centerCardX - 300) * -0.05),
      cardHeight: playerCardHeight,
      cardWidth: playerCardWidth,
      isSelected: false,
    );
    state = state.copyWith(
      pickedCards: state.pickedCards.add(newCard),
      requireChoose: true,
    );

    Future.delayed(const Duration(milliseconds: 20), () {
      state = state.copyWith(
        pickedCards: state.pickedCards.map((e) {
          if (e.key == newCard.key) {
            return e.copyWith(
              cardPostion: (
                centerCardX + Random().nextInt(30),
                centerCardY + Random().nextInt(30)
              ),
              cardHeight: 300,
              cardWidth: 200,
              cardRotaion:
                  atan((centerCardY - 500) / (centerCardX - 300) * -0.05) + 1.1,
            );
          }
          return e;
        }).toIList(),
      );
    });
  }

  void playRequiredChooseCard() {
    final card = state.pickedCards.first;

    state = state.copyWith(
      requireChoose: false,
      cards: state.cards.addAll(state.pickedCards),
      pickedCards: <NewCard>[].lock,
    );
    removeCard(card.key);
  }

  void takeCard() {
    final card = state.pickedCards.first;
    final cardLen = state.cards.length;
    final startCardPos = cardLen <= 15
        ? (playerCardCenterX, playerCardCenterY + (cardLen / 2) * offset)
        : (playerCardCenterX, playerCardCenterY + (15 / 2) * offset);
    state = state.copyWith(
      pickedCards: state.pickedCards.map((e) {
        if (e.key == card.key) {
          return e.copyWith(
            cardPostion: startCardPos,
          );
        }
        return e;
      }).toIList(),
    );
    Future.delayed(const Duration(milliseconds: 1), () {
      state = state.copyWith(
        cards: state.cards.addAll(state.pickedCards),
        pickedCards: <NewCard>[].lock,
        requireChoose: false,
      );
      restPlayerCards();
    });
  }

  void wildCardChangeTopCardColor(Enum$Color color) {
    state = state.copyWith(
      wildCardPlayed: false,
      topCard: state.topCard.map((e) {
        if (e.key == state.topCard.last.key) {
          return e.copyWith(card: e.card.copyWith(color: color));
        }
        return e;
      }).toIList(),
    );
  }

  void playedWildCard() {
    state = state.copyWith(
      wildCardPlayed: !state.wildCardPlayed,
    );
  }

  void validCardPosition(IList<Fragment$CardFragmnet> validMoves) {
    state = state.copyWith(
        cards: state.cards.map((e) {
      if (validMoves.contains(e.card) &&
          e.cardHeight != growMainCardHeight &&
          e.cardHeight != growSecondcardHeight) {
        return e.copyWith(
            cardWidth: playerCardWidth + 10,
            cardHeight: playerCardHeight + 10,
            cardPostion: (validCardPositionX, e.cardPostion.$2));
      }
      return e;
    }).toIList());
  }

  void playPopUpAnimation() {
    state = state.copyWith(playPopUpAnimation: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(playPopUpAnimation: false);
    });
  }

  void clearState() {
    state = state.copyWith(
      id: '',
      playerName: Fragment$PlayerFragment(
        name: '',
        cardCount: 0,
      ),
      winnerName: null,
      topCard: <NewCard>[].lock,
      lastColor: '',
      lastNumber: 0,
      players: <NewPlayer>[].lock,
      cards: <NewCard>[].lock,
      currentPlayer: '1',
      gameDirection: Enum$Direction.$unknown,
      validmoves: <Fragment$CardFragmnet>[].lock,
      pickCount: 0,
      requireChoose: false,
      isFirstTap: false,
      cardOffset: 0,
      currentState: null,
      prevState: null,
      isGameStarted: false,
      pickedCards: <NewCard>[].lock,
      wildCardPlayed: false,
      playPopUpAnimation: false,
      otherPlayers: <Fragment$PlayerFragment>[].lock,
    );
  }

  void test() {
    state.audioPlayer.play(AssetSource('pick_card.mp3'));
  }

  void playSkipCardSound() {
    state.audioPlayer.play(AssetSource('skip.mp3'));
  }

  void playReverseCardSound() {
    state.audioPlayer.play(AssetSource('reverse.mp3'));
  }

  void playWildCardSound() {
    state.audioPlayer.play(AssetSource('wild_card.mp3'));
  }

  void playlastCardSound() {
    state.audioPlayer.play(AssetSource('last_card.mp3'));
  }

  void playPickUmUPSound() {
    state.audioPlayer.play(AssetSource('pick_up.mp3'));
  }

  void playerWinSound(){
    state.audioPlayer.play(AssetSource('win.mp3'));
  }
}
