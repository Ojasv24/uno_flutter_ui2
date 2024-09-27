import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/page/components/center_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/main_player_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/other_player.dart';
import 'package:uno_flutter_ui2/src/page/components/white_board.dart';
import 'package:uno_flutter_ui2/src/page/components/wild_card_selection.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/color_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

import '../riverpod/constants/main_player_cards_constants.dart';
import 'components/pick_cards.dart';

class Gamepage extends HookConsumerWidget {
  const Gamepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
    final start = useMutation$StartGame();
    final pick = useMutation$PickCard();
    final move = useMutation$Move();
    final keep = useMutation$KeepCard();

    void runMoveMutations(String id, Enum$Color color) {
      move.runMutation(Variables$Mutation$Move(cardId: id, cardColor: color));
    }

    return SafeArea(
      child: GestureDetector(
        onTap: () {
          if (state.isFirstTap) {
            stateNotifier.restPlayerCards();
          }
        },
        child: Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/bg.jpg'), fit: BoxFit.fill)),
          child: FittedBox(
            child: SizedBox(
              width: screenWidth,
              height: screenHeight,
              child: Stack(
                children: [
                  if (state.players.isNotEmpty) ...{
                    for (final player in state.players) ...{
                      ...showOtherPlayer(ref, player)
                    }
                  },
                  WhiteBoard(
                    top: 1080 - 200,
                    left: 1920 / 2 - 500,
                    width: 1000,
                    height: 200,
                    color: stateNotifier.myTurn()
                        ? whiteBoardYellowColor
                        : whiteBoardWhiteColor,
                  ),
                  ...getCenterCards(ref),
                  ...getMainPlayerCards(ref),
                  ...getPickCards(ref),
                  Positioned(
                      top: 300,
                      left: 500,
                      child: ElevatedButton(
                        onPressed: () {
                          pick.runMutation();
                        },
                        child: const Text(
                          "Pick Card",
                          style: TextStyle(fontSize: 32),
                        ),
                      )),
                  Center(
                    child: ElevatedButton(
                        onPressed: () {}, child: const Text("Start")),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Column(
                      children: [
                        state.pickedCards.isNotEmpty
                            ? Text(
                                state.pickedCards.first.cardPostion.toString())
                            : const Text("No card"),
                        Text(ref.watch(roomProvider)),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: ElevatedButton(
                        child: const Text("Start"),
                        onPressed: () {
                          start.runMutation();
                        }),
                  ),
                  Positioned(
                      top: 500,
                      left: 400,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 500),
                        opacity: state.requireChoose ? 1 : 0,
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 500),
                          scale: state.requireChoose ? 1 : 0,
                          child: ElevatedButton(
                            onPressed: () {
                              stateNotifier.takeCard();
                              pick.runMutation();
                            },
                            child: const Text(
                              "Keep",
                              style: TextStyle(fontSize: 72),
                            ),
                          ),
                        ),
                      )),
                  Positioned(
                      top: 500,
                      left: 1225,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 500),
                        opacity: state.requireChoose ? 1 : 0,
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 500),
                          scale: state.requireChoose ? 1 : 0,
                          child: ElevatedButton(
                            onPressed: () {
                              final card = state.pickedCards.first;
                              if (card.card.cardType !=
                                      Enum$CardType.WILD_CARD &&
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
                              style: TextStyle(fontSize: 72),
                            ),
                          ),
                        ),
                      )),
                  Positioned(
                      top: 500,
                      left: 400,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 500),
                        opacity: state.requireChoose ? 1 : 0,
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 500),
                          scale: state.requireChoose ? 1 : 0,
                          child: ElevatedButton(
                            onPressed: () {
                              stateNotifier.takeCard();
                              keep.runMutation();
                            },
                            child: const Text(
                              "Keep",
                              style: TextStyle(fontSize: 72),
                            ),
                          ),
                        ),
                      )),
                  const WildCardSelection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
