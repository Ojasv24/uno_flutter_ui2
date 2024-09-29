import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/back_card_model.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

List<Widget> getPickCards(WidgetRef ref) {
  final state = ref.watch(roomStateBlocProvider);
  List<Widget> cards = <Widget>[];
  for (var i = 0; i < state.pickedCards.length; i++) {
    cards.add(
      AnimatedPositioned(
        key: state.pickedCards[i].key,
        height: state.pickedCards[i].cardHeight,
        width: state.pickedCards[i].cardWidth,
        duration: const Duration(milliseconds: 500),
        top: state.pickedCards[i].cardPostion.$1,
        left: state.pickedCards[i].cardPostion.$2,
        curve: Curves.easeInOut,
        child: LayoutBuilder(builder: (context, BoxConstraints constraints) {
          return AnimatedRotation(
            duration: const Duration(milliseconds: 500),
            turns: state.pickedCards[i].cardRotaion,
            curve: Curves.easeInOut,
            child: UnoCardModel(
              card: state.pickedCards[i].card,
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
