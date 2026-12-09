import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/other_player_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/models/new_card.dart';
import 'package:uno_flutter_ui2/src/riverpod/models/new_player.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

import 'constants/center_cards_constants.dart';
import 'constants/screen_constants.dart';

extension RoomStateBlocX on RoomStateBloc {
  void noob() {
    ref.listen(listenStateProvider, (previous, current) {
      if (previous != null && current.value != null && !state.isGameStarted) {
        if (current.value != null) {
          state = state.copyWith(
            otherPlayers: current.value!.players.toIList(),
            id: current.value!.id,
          );
        }

        if (current.value!.state != null &&
                current.value!.state!.cards.isNotEmpty ||
            (previous.value!.winner != null && current.value!.winner == null)) {
          startGame(current.value!);
          state = state.copyWith(
            prevState: null,
            currentState: current.value,
            isGameStarted: true,
          );
        }
      } else if (state.isGameStarted) {
        final gameState = current.value!.state!;
        final perviousState = previous!.value!.state!;

        final currentPlayer = getWhichPlayerTurnName(gameState);
        final perviousPlayer = getWhichPlayerTurnName(perviousState);

        bool isMyMove = getIsMyMove(currentPlayer);
        bool isMyperviousMove = getIsMyMove(perviousPlayer);

        if (isMyperviousMove) {
          if (gameState.requireChoose) {
            pickedCardRequiredChoose(
                getPickedCards(gameState, perviousState).first);
          } else {
            mePickedCard(gameState, perviousState);
          }
        } else {
          otherPlayerPickedCard(gameState, perviousState);
        }

        if (!isMyperviousMove) {
          makePerviousPlayerMove(perviousPlayer, gameState, perviousState);
        }
        // if (isMyMove) {
        //   validCardPosition(gameState.validmoves.toIList());
        // }

        // check if any player has last card

        for (final player in gameState.players) {
          if (player.cardCount == 1) {
            playlastCardSound();
            break;
          }
        }

        state = state.copyWith(
            id: current.value!.id,
            prevState: previous.value,
            currentState: current.value,
            currentPlayer: gameState.currentPlayer,
            requireChoose: gameState.requireChoose,
            gameDirection: gameState.gameDirection,
            pickCount: gameState.pickCount,
            validmoves: gameState.validmoves.toIList(),
            winnerName: current.value!.winner?.name,
            isGameStarted: current.value!.winner == null ? true : false);
        Future.microtask(() {
          validCardPosition(gameState.validmoves.toIList());
          if (gameState.validmoves.isEmpty && isMyMove) {}
        });
        if (gameState.topcard != perviousState.topcard &&
            (gameState.topcard.cardType == Enum$CardType.REVERSE_CARD ||
                gameState.topcard.cardType == Enum$CardType.SKIP_CARD)) {
          playPopUpAnimation();
          if (gameState.topcard.cardType == Enum$CardType.REVERSE_CARD) {
            playReverseCardSound();
          } else {
            playSkipCardSound();
          }
        }
        if (gameState.topcard != perviousState.topcard &&
                gameState.topcard.cardType == Enum$CardType.WILD_CARD ||
            gameState.topcard.cardType == Enum$CardType.WILD_DRAW_FOUR_CARD) {
          playWildCardSound();
        }
      }
    });
  }

  void makePerviousPlayerMove(
      String perviousPlayer,
      Subscription$ListenState$roomState$state gameState,
      Subscription$ListenState$roomState$state perviousGameState) {
    final currentCardCount = gameState.players
        .where((element) => element.name == perviousPlayer)
        .first
        .cardCount;

    final previousCardCount = perviousGameState.players
        .where((element) => element.name == perviousPlayer)
        .first
        .cardCount;

    NewPlayer player = getPlayerUsingName(perviousPlayer);

    Fragment$CardFragmnet topCard = gameState.topcard;

    if (currentCardCount < previousCardCount) {
      removeCardsForOtherPlayer(player, topCard);
    }
  }

  String getWhichPlayerTurnName(
      Subscription$ListenState$roomState$state gameState) {
    final curPlayer = int.parse(gameState.currentPlayer);
    return gameState.players[curPlayer].name;
  }

  bool getIsMyMove(String currentPlayerTurn) {
    if (currentPlayerTurn == ref.read(nameProvider)) {
      return true;
    }
    return false;
  }

  void mePickedCard(Subscription$ListenState$roomState$state gameState,
      Subscription$ListenState$roomState$state perviousGameState) {
    final cardCountInPerviousGameState = getCardCountForPlayer(
        perviousGameState, perviousGameState.currentPlayer);
    final cardCountInGameState =
        getCardCountForPlayer(gameState, perviousGameState.currentPlayer);
    if (cardCountInPerviousGameState < cardCountInGameState) {
      pickCards(getPickedCards(gameState, perviousGameState));
    }
  }

  void otherPlayerPickedCard(Subscription$ListenState$roomState$state gameState,
      Subscription$ListenState$roomState$state perviousGameState) {
    final cardCountInPerviousGameState = getCardCountForPlayer(
        perviousGameState, perviousGameState.currentPlayer);
    final cardCountInGameState =
        getCardCountForPlayer(gameState, perviousGameState.currentPlayer);
    if (cardCountInPerviousGameState < cardCountInGameState) {
      pickOtherPlayerCards(cardCountInGameState - cardCountInPerviousGameState,
          getPlayerUsingName(getWhichPlayerTurnName(perviousGameState)));
    }
  }

  List<Fragment$CardFragmnet> getPickedCards(
      Subscription$ListenState$roomState$state gameState,
      Subscription$ListenState$roomState$state perviousGameState) {
    List<Fragment$CardFragmnet> cards = [];
    for (final card in gameState.cards) {
      if (!perviousGameState.cards.contains(card)) {
        cards.add(card);
      }
    }
    return cards;
  }

  void startGame(Subscription$ListenState$roomState roomState) {
    var gameState = roomState.state!;
    state = state.copyWith(
      topCard: [
        NewCard(
          key: GlobalKey(),
          card: Fragment$CardFragmnet(
            color: gameState.topcard.color,
            id: gameState.topcard.id,
            number: gameState.topcard.number,
            cardType: gameState.topcard.cardType,
          ),
          cardPostion: (centerCardX, centerCardY),
          cardRotaion: 0,
          cardHeight: centerCardHeight,
          cardWidth: centerCardWidth,
          isSelected: false,
        )
      ].lock,
      playerName: Fragment$PlayerFragment(
        name: ref.read(nameProvider),
        cardCount: 8,
      ),
    );

    firstTimeSetCards(gameState);

    var players = state.players.toList();
    var noOfPlayers = gameState.players.length;
    var positions = getOtherPlayersPosition(noOfPlayers);
    var postionIndex = 0;
    for (int i = 0; i < noOfPlayers; i++) {
      if (gameState.players[i].name == ref.read(nameProvider)) continue;
      final pos = positions[postionIndex];
      players.add(
        NewPlayer(
          cardCount: gameState.players[i].cardCount,
          playerInfo: Fragment$PlayerFragment(
            name: gameState.players[i].name,
            cardCount: gameState.players[i].cardCount,
          ),
          whiteBoxSize: (
            height: pos.height,
            left: pos.left,
            top: pos.top,
            width: pos.width
          ),
          playerInfoTab: (
            topForBox: pos.topForBox,
            leftForBox: pos.leftForBox,
            topForSmallBox: pos.topForSmallBox,
            leftForSmallBox: pos.leftForSmallBox,
          ),
          cardHeight: pos.cardHeight,
          isVertical: pos.isVertical,
          postion: pos.isVertical
              ? (
                  (pos.top + pos.height / 2) - (pos.cardHeight * 0.66 / 1.8),
                  pos.isLeft ? 160 : screenWidth - 160 - pos.cardHeight,
                )
              : (
                  90,
                  (pos.left + pos.width / 2) - (pos.cardHeight * 0.30 / 1.8),
                ),
          key: GlobalKey(),
          cards: <NewCard>[].lock,
          isMyTurn: false,
        ),
      );
      postionIndex += 1;
    }
    state = state.copyWith(players: players.lock);
    for (int i = 0; i < noOfPlayers - 1; i++) {
      setOtherPlayerCards(state.players[i]);
    }
  }

  List<OtherPlayerConstants> getOtherPlayersPosition(int noOfPlayers) {
    switch (noOfPlayers) {
      case 2:
        return twoPlayerPostitons;
      case 3:
        return threePlayerPostitons;
      case 4:
        return fourPlayerPostitons;
      case 5:
        return fivePlayerPostitons;
      default:
        return twoPlayerPostitons;
    }
  }

  int getCardCountForPlayer(
      Subscription$ListenState$roomState$state roomState, String playerIndex) {
    final playerPlayed = int.parse(playerIndex);
    return roomState.players[playerPlayed].cardCount;
  }
}
