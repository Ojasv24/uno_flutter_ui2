import 'dart:math';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/riverpod/new_card.dart';

part 'state_bloc.freezed.dart';
part 'state_bloc.g.dart';

class NewPlayer {
  Fragment$PlayerFragment player;
  double playerPostion;
  NewPlayer({required this.playerPostion, required this.player});
}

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
  }) = _RoomState;
}

@riverpod
class RoomStateBloc extends _$RoomStateBloc {
  static const screenHeight = 1080;
  static const screenWidth = 1920;

  // Player Cards Orginal Values
  final playerCardHeight = 240.0;
  final double playerCardCenterX = screenHeight - 250;
  final double playerCardCenterY = screenWidth / 2 - 80;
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
      topCard: [
        NewCard(
          key: const Key('1'),
          card: Fragment$CardFragmnet(
            color: Enum$Color.RED,
            id: '1',
            number: '2',
            cardType: Enum$CardType.$unknown,
          ),
          cardPostion: (centerCardX, centerCardY),
          cardRotaion: 0,
          cardHeight: centerCardHeight,
          isSelected: false,
        )
      ].lock,
      lastColor: '',
      lastNumber: 0,
      players: <NewPlayer>[].lock,
      cards: <NewCard>[].lock,
      currentPlayer: '',
      gameDirection: Enum$Direction.$unknown,
      validmoves: <Fragment$CardFragmnet>[].lock,
      pickCount: 0,
      requireChoose: false,
      isFirstTap: false,
    );
  }

  void startGame() {
    print("start");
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
    );
    firstTimeSetCards();
  }

  void getCardPosition(int cardLen) {}

  void firstTimeSetCards() {
    List<NewCard> cards = [];
    const cardlen = 18;
    List<(double, double)> cardPosList = [];
    // if (cards.length % 2 == 0) {
    var leftI = 1;
    var rightI = 0;
    print((playerCardCenterX, playerCardCenterY));
    for (int i = 0; i < cardlen; i++) {
      var cardPos = (0.0, 0.0);
      if (i >= 14) {
        if (i % 2 == 0) {
          cardPos = (playerCardCenterX, playerCardCenterY - (offset * rightI));
          // rightI += 1;
        } else {
          cardPos = (playerCardCenterX, playerCardCenterY + (offset * leftI));
          // leftI += 1;
        }
      } else {
        if (i % 2 == 0) {
          cardPos = (playerCardCenterX, playerCardCenterY - (offset * rightI));
          rightI += 1;
        } else {
          cardPos = (playerCardCenterX, playerCardCenterY + (offset * leftI));
          leftI += 1;
        }
      }

      cardPosList.add(cardPos);
    }
    // sort with second value
    cardPosList.sort((a, b) => a.$2.compareTo(b.$2));
    print(cardPosList);
    for (int i = 0; i < cardlen; i++) {
      cards.add(NewCard(
        key: GlobalKey(),
        card: Fragment$CardFragmnet(
          color: Enum$Color.RED,
          id: i.toString(),
          number: '2',
          cardType: Enum$CardType.NUMBER_CARD,
        ),
        cardPostion: cardPosList[i],
        // cardPostion: (200, 200),
        cardRotaion: 0,
        cardHeight: playerCardHeight,
        isSelected: false,
      ));
    }
    state = state.copyWith(
      cards: cards.lock,
    );
    print("called");
  }

  void shiftLeftCards() {
    List<NewCard> cards = [];
    final cardlen = state.cards.length;
    List<(double, double)> cardPosList = [];
    print(state.cards.map((e) => print(e.cardPostion)));
    var countOfRightCardsOnSamePostion = 0;
    for (int i = state.cards.length - 1; i > 0; i--) {
      if (state.cards[i].cardPostion.$2 == state.cards[i - 1].cardPostion.$2) {
        countOfRightCardsOnSamePostion += 1;
      } else {
        break;
      }
    }
    print(countOfRightCardsOnSamePostion);
    cardPosList = [state.cards[0].cardPostion];
    var indx = 1;
    for (int i = 1; i < state.cards.length; i++) {
      while (state.cards[i].cardPostion == state.cards[0].cardPostion) {
        cardPosList.add(state.cards[0].cardPostion);
        i += 1;
        continue;
      }
      if (countOfRightCardsOnSamePostion != 0) {
        cardPosList.add(state.cards[0].cardPostion);
        countOfRightCardsOnSamePostion -= 1;
        continue;
      }
      print(state.cards[i].cardPostion.$2);
      var cardPos = (
        state.cards[i].cardPostion.$1,
        state.cards[i].cardPostion.$2 - (offset)
      );
      cardPosList.add(cardPos);
      indx += 1;
    }
    List<NewCard> ncards = state.cards.toList();
    for (int i = 0; i < cards.length; i++) {
      ncards[i] = ncards[i].copyWith(cardPostion: cardPosList[i]);
      // cards[i].cardPostion = cardPosList[i];
      cards.add(cards[i]);
    }
    state = state.copyWith(
      cards: ncards.lock,
    );

    print(cards.map((e) => print(e.cardPostion)));
  }

  void restPlayerCards() {
    // List<NewCard> cards = [];
    // final cardlen = state.cards.length;
    // List<(double, double)> cardPosList = [];
    // // if (cards.length % 2 == 0) {
    // var leftI = 1;
    // var rightI = 0;
    // for (int i = 0; i < state.cards.length; i++) {
    //   var cardPos = (0.0, 0.0);
    //   if (i % 2 == 0) {
    //     cardPos = (playerCardCenterX, playerCardCenterY - (offset * rightI));
    //     rightI += 1;
    //   } else {
    //     cardPos = (playerCardCenterX, playerCardCenterY + (offset * leftI));
    //     leftI += 1;
    //   }
    //   cardPosList.add(cardPos);
    // }
    // // sort with second value
    // cardPosList.sort((a, b) => a.$2.compareTo(b.$2));
    // cards = state.cards.toList();
    // for (int i = 0; i < state.cards.length; i++) {
    //   // state.cards[i].cardPostion = cardPosList[i];
    //   // state.cards[i].cardRotaion = playerCardRotation;
    //   // state.cards[i].cardHeight = playerCardHeight;
    //   // state.cards[i].isSelected = false;

    //   cards[i] = state.cards[i].copyWith(
    //     cardPostion: cardPosList[i],
    //     cardRotaion: playerCardRotation,
    //     cardHeight: playerCardHeight,
    //     isSelected: false,
    //   );

    //   cards.add(state.cards[i]);
    // }

    // state = state.copyWith(
    //   cards: cards.lock,
    //   isFirstTap: false,
    // );

    final cardLen = state.cards.length;
    final startCardPos =
        (playerCardCenterX - (cardLen / 2) * offset, playerCardCenterY);

    state = state.copyWith(
      cards: state.cards
          .map((e) => e.copyWith(
              cardPostion: startCardPos,
              cardRotaion: playerCardRotation,
              cardHeight: playerCardHeight,
              isSelected: false))
          .toIList(),
      isFirstTap: false,
    );
  }

  void removeCard(Key key) {
    final card = state.cards.where((element) => element.key == key).first;
    // var newCardsList =
    //     state.cards.where((element) => element.key != key).toList();

    var newCardsList = state.cards.remove(card);

    var topCardList = state.topCard;
    // List<NewCard> newTopCardList = [...state.topCard, card];

    newCardsList.where((element) => element.key == card.key).first.copyWith(
        cardRotaion: atan((centerCardY - card.cardPostion.$2) /
            (centerCardX - card.cardPostion.$1) *
            -0.05),
        cardPostion: (centerCardX + Random().nextInt(30), centerCardY),
        cardHeight: centerCardHeight,
        isSelected: true);

    // newTopCardList
    //         .where((element) => element.key == card.key)
    //         .first
    //         .cardRotaion =
    //     atan((centerCardY - card.cardPostion.$2) /
    //         (centerCardX - card.cardPostion.$1) *
    //         -0.05);

    // newTopCardList
    //     .where((element) => element.key == card.key)
    //     .first
    //     .cardPostion = (centerCardX + Random().nextInt(30), centerCardY);

    // newTopCardList
    //     .where((element) => element.key == card.key)
    //     .first
    //     .cardHeight = centerCardHeight;

    // newTopCardList
    //     .where((element) => element.key == card.key)
    //     .first
    //     .isSelected = true;

    state = state.copyWith(
      topCard: topCardList.add(card.copyWith(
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
    NewCard centerCard;
    NewCard leftCard;
    NewCard rightCard;
    var cards = state.cards.toList();
    for (int i = 0; i < cards.length; i++) {
      if (cards[i].key == key) {
        centerCard = cards[i];
        if (i != 0) {
          leftCard = cards[i - 1];
          // cards[i - 1].cardHeight = 280;
          // cards[i - 1].cardPostion =
          //     (leftCard.cardPostion.$1 - 80, leftCard.cardPostion.$2 - 30);
          // cards[i - 1].cardRotaion =
          //     cards[i - 1].cardRotaion - 0.03;

          leftCard = cards[i - 1].copyWith(
            cardHeight: 280,
            cardPostion: (
              leftCard.cardPostion.$1 - 80,
              leftCard.cardPostion.$2 - 30
            ),
            cardRotaion: cards[i - 1].cardRotaion - 0.03,
          );
        }
        if (i != cards.length - 1 && (i == i - 1 || cards.length == 2)) {
          rightCard = cards[i + 1];
          // cards[i + 1].cardHeight = 280;
          // state.cards[i + 1].cardPostion =
          //     (rightCard.cardPostion.$1 - 30, rightCard.cardPostion.$2 + 50);
          // state.cards[i + 1].cardRotaion =
          //     state.cards[i + 1].cardRotaion + 0.03;

          cards[i + 1] = cards[i + 1].copyWith(
            cardHeight: 280,
            cardPostion: (
              rightCard.cardPostion.$1 - 30,
              rightCard.cardPostion.$2 + 50
            ),
            cardRotaion: cards[i + 1].cardRotaion + 0.03,
          );
        }
        var card = cards[i];
        // state.cards[i].cardHeight = 300;
        // state.cards[i].cardPostion =
        //     (card.cardPostion.$1 - 200, card.cardPostion.$2);
        // state.cards[i].cardHeight = 300;
        // state.cards[i].isSelected = true;

        cards[i] = cards[i].copyWith(
          cardHeight: 300,
          cardPostion: (card.cardPostion.$1 - 200, card.cardPostion.$2),
          isSelected: true,
        );
      }
    }
    state = state.copyWith(
      cards: cards.lock,
      isFirstTap: true,
    );
    // state = state.copyWith(
    //   cards: [

    //   ],
    // );
  }
}
