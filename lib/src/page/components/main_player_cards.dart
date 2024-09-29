import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

List<Widget> getMainPlayerCards(WidgetRef ref) {
  final state = ref.watch(roomStateBlocProvider);
  final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
  final move = useMutation$Move();
  void runMoveMutations(String id, Enum$Color color) {
    move.runMutation(Variables$Mutation$Move(cardId: id, cardColor: color));
  }

  final cardList = <Widget>[];
  for (var i = 0; i < state.cards.length; i++) {
    cardList.add(AnimatedPositioned(
      key: state.cards[i].key,
      height: state.cards[i].cardHeight,
      width: state.cards[i].cardWidth,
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
              bordercolor: state.validmoves.contains(state.cards[i].card)
                  ? Color.fromARGB(254, 39, 71, 2)
                  : Colors.white,
              card: state.cards[i].card,
              onPressed: () {
                final card = state.cards[i];
                if (!state.isFirstTap) {
                  stateNotifier.makeBigForSelection(card.key);
                  stateNotifier.validCardPosition(state.validmoves);
                }
                if (state.isFirstTap &&
                    state.cards[i].isSelected &&
                    stateNotifier.isCardAllowedToPlayed(card.card.id)) {
                  if (card.card.cardType != Enum$CardType.WILD_CARD &&
                      card.card.cardType != Enum$CardType.WILD_DRAW_FOUR_CARD) {
                    runMoveMutations(card.card.id, card.card.color);
                  } else {
                    stateNotifier.playedWildCard();
                  }
                  stateNotifier.removeCard(card.key);
                }
                if (state.isFirstTap && !state.cards[i].isSelected) {
                  stateNotifier.restPlayerCards();
                  stateNotifier.makeBigForSelection(card.key);
                  stateNotifier.validCardPosition(state.validmoves);
                }
              },
              height: constraints.maxHeight,
              width: constraints.maxWidth,
            );
          },
        ),
      ),
    ));
  }
  return cardList;
}
