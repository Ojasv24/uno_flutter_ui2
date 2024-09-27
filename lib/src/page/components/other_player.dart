import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/page/components/white_board.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/color_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/new_player.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc_listen.dart';

List<Widget> showOtherPlayer(WidgetRef ref, NewPlayer player) {
  final state = ref.watch(roomStateBlocProvider);
  final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
  final List<Widget> playerWidget = [
    WhiteBoard(
      top: player.whiteBoxSize.top,
      left: player.whiteBoxSize.left,
      width: player.whiteBoxSize.width,
      height: player.whiteBoxSize.height,
      color: stateNotifier.myTurnForOtherPlayers(player)
          ? whiteBoardYellowColor
          : whiteBoardWhiteColor,
    ),
    Positioned(
      top: player.whiteBoxSize.top,
      left: player.whiteBoxSize.left,
      child: Text(state.currentPlayer),
    ),
  ];
  for (var i = 0; i < player.cards.length; i++) {
    playerWidget.add(AnimatedPositioned(
        key: player.cards[i].key,
        height: player.cards[i].cardHeight,
        width: player.cards[i].cardWidth,
        duration: const Duration(milliseconds: 500),
        top: (player.cards[i].cardPostion.$1),
        left: (player.cards[i].cardPostion.$2),
        curve: Curves.easeInOut,
        child: AnimatedRotation(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          turns: player.cards[i].cardRotaion,
          child: LayoutBuilder(
            builder: (context, BoxConstraints constraints) {
              return UnoCardModel(
                card: player.cards[i].card,
                onPressed: () {},
                height: constraints.maxHeight,
                width: constraints.maxWidth,
              );
            },
          ),
        )));
  }
  return playerWidget;
}
