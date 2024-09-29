import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/model/back_card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/color_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/main_player_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class KeepPlayWidget extends HookConsumerWidget {
  const KeepPlayWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
    final keep = useMutation$KeepCard();
    final move = useMutation$Move();
    void runMoveMutations(String id, Enum$Color color) {
      move.runMutation(Variables$Mutation$Move(cardId: id, cardColor: color));
    }

    return Stack(
      children: [
        Positioned(
            top: 550,
            left: 400,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.requireChoose ? 1 : 0,
              // opacity: 1,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.requireChoose ? 1 : 0,
                // scale: 1,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: whiteBoardWhiteColor,
                    elevation: 20,
                  ),
                  onPressed: () {
                    stateNotifier.takeCard();
                    keep.runMutation();
                  },
                  child: const Text(
                    "Keep",
                    style: TextStyle(
                      fontSize: 72,
                      color: Colors.deepPurpleAccent,
                    ),
                  ),
                ),
              ),
            )),
        Positioned(
            top: 550,
            left: 1225,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.requireChoose ? 1 : 0,
              // opacity: 1,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.requireChoose ? 1 : 0,
                // scale: 1,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: whiteBoardWhiteColor,
                    elevation: 20,
                  ),
                  onPressed: () {
                    final card = state.pickedCards.first;
                    if (card.card.cardType != Enum$CardType.WILD_CARD &&
                        card.card.cardType !=
                            Enum$CardType.WILD_DRAW_FOUR_CARD) {
                      runMoveMutations(card.card.id, card.card.color);
                    } else {
                      stateNotifier.playedWildCard();
                    }
                    stateNotifier.playRequiredChooseCard();
                  },
                  child: const Text(
                    "Play",
                    style: TextStyle(
                      fontSize: 72,
                      color: Colors.deepPurpleAccent,
                    ),
                  ),
                ),
              ),
            )),
      ],
    );
  }
}
