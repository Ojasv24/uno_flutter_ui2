import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

List<Widget> getMainPlayerCards(WidgetRef ref) {
  final state = ref.watch(roomStateBlocProvider);
  final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
  final cardList = <Widget>[];
  for (var i = 0; i < state.cards.length; i++) {
    cardList.add(AnimatedPositioned(
      key: state.cards[i].key,
      height: state.cards[i].cardHeight,
      width: state.cards[i].cardHeight / 1.8,
      duration: const Duration(milliseconds: 500),
      top: (state.cards[i].cardPostion.$1),
      left: (state.cards[i].cardPostion.$2),
      curve: Curves.easeInOut,
      child: AnimatedRotation(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        turns: state.cards[i].cardRotaion,
        child: LayoutBuilder(
          builder: (context, BoxConstraints constraints) {
            return UnoCardModel(
              card: state.cards[i].card,
              onPressed: () {
                print("HI");
                final card = state.cards[i];
                if (!state.isFirstTap) {
                  stateNotifier.makeBigForSelection(card.key);
                }
                if (state.isFirstTap && state.cards[i].isSelected) {
                  stateNotifier.removeCard(card.key);
                }
                if (state.isFirstTap && !state.cards[i].isSelected) {
                  stateNotifier.restPlayerCards();
                  stateNotifier.makeBigForSelection(card.key);
                }
                print(MediaQuery.of(context).size.height);
                print(state.cards[i].cardHeight);
                print(constraints.maxHeight);
                // stateNotifier.makeBigForSelection(card.key);
              },
              height: constraints.maxHeight,
            );
          },
        ),
      ),
    ));
  }
  return cardList;
  // return Text("${state.cards.length}");
}
