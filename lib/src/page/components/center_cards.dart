import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

List<Widget> getCenterCards(WidgetRef ref) {
  final state = ref.watch(roomStateBlocProvider);
  List<Widget> cards = <Widget>[];
  for (var i = 0; i < state.topCard.length; i++) {
    cards.add(
      AnimatedPositioned(
        key: state.topCard[i].key,
        height: state.topCard[i].cardHeight,
        width: state.topCard[i].cardWidth,
        duration: const Duration(milliseconds: 500),
        top: state.topCard[i].cardPostion.$1,
        left: state.topCard[i].cardPostion.$2,
        curve: Curves.easeInOut,
        child: LayoutBuilder(
          builder: (context, BoxConstraints constraints) {
            return AnimatedRotation(
              duration: const Duration(milliseconds: 500),
              turns: state.topCard[i].cardRotaion,
              curve: Curves.easeInOut,
              child: UnoCardModel(
                card: state.topCard[i].card,
                height: constraints.maxHeight,
                width: constraints.maxWidth,
              ),
            );
          },
        ),
      ),
    );
  }
  return cards;
}
