import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

List<Widget> getCenterCards(WidgetRef ref) {
  final state = ref.watch(roomStateBlocProvider);
  List<Widget> cards = <Widget>[];
  for (var i = 0; i < state.topCard.length; i++) {
    final card = state.topCard[i];
    print(card.cardHeight);
    cards.add(
      AnimatedPositioned(
        key: card.key,
        height: card.cardHeight,
        width: card.cardWidth,
        duration: const Duration(milliseconds: 500),
        top: card.cardPostion.$1,
        left: card.cardPostion.$2,
        curve: Curves.easeInOut,
        child: LayoutBuilder(builder: (context, BoxConstraints constraints) {
          return AnimatedRotation(
            duration: const Duration(milliseconds: 500),
            turns: card.cardRotaion,
            curve: Curves.easeInOut,
            child: UnoCardModel(
              card: card.card,
              height: constraints.maxHeight,
              width: constraints.maxWidth,
            ),
          );
        }),
      ),
    );
  }
  return cards;
}
