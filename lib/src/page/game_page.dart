import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/page/components/main_player_cards.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class Gamepage extends HookConsumerWidget {
  const Gamepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);

    useEffect(() {
      Future.microtask(() {
        stateNotifier.startGame();
      });
      return null;
    }, []);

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
            fit: BoxFit.fill,
            child: SizedBox(
              width: 1920,
              height: 1080,
              child: Stack(
                children: [
                  Positioned(
                      top: 1080 / 2 - 220,
                      left: 100,
                      child: Container(
                        width: 120,
                        height: 500,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              spreadRadius: 10,
                              blurRadius: 7,
                              offset: const Offset(
                                  0, 3), // changes position of shadow
                            )
                          ],
                          border: Border.all(color: Colors.black),
                          color: Color(0xffD9D9D9),
                          borderRadius: BorderRadius.circular(50),
                        ),
                      )),
                  if (state.players.isNotEmpty &&
                      state.players[0].cards.isNotEmpty) ...{
                    for (var i = 0; i < state.players[0].cardCount; i++) ...{
                      AnimatedPositioned(
                        key: state.players[0].cards[i].key,
                        height: state.players[0].cards[i].cardHeight,
                        width: state.players[0].cards[i].cardHeight / 1.8,
                        duration: const Duration(milliseconds: 500),
                        top: (state.players[0].cards[i].cardPostion.$1),
                        left: (state.players[0].cards[i].cardPostion.$2),
                        curve: Curves.easeInOut,
                        child: AnimatedRotation(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          turns: state.players[0].cards[i].cardRotaion,
                          child: LayoutBuilder(
                            builder: (context, BoxConstraints constraints) {
                              return UnoCardModel(
                                card: state.players[0].cards[i].card,
                                onPressed: () {
                                  print(state.players[0].cards[i].key);
                                  stateNotifier.removeCardsForOtherPlayer(
                                      state.players[0],
                                      state.players[0].cards[i].key);
                                },
                                height: constraints.maxHeight,
                              );
                            },
                          ),
                        ),
                      )
                    },
                  },
                  Positioned(
                      top: 1080 - 200,
                      left: 1920 / 2 - 500,
                      child: Container(
                        width: 1000,
                        height: 200,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              spreadRadius: 10,
                              blurRadius: 7,
                              offset: const Offset(
                                  0, 3), // changes position of shadow
                            )
                          ],
                          border: Border.all(color: Colors.black),
                          color: Color(0xffD9D9D9),
                          borderRadius: BorderRadius.circular(50),
                        ),
                      )),
                  for (var i = 0; i < state.topCard.length; i++) ...{
                    AnimatedPositioned(
                        key: state.topCard[i].key,
                        duration: const Duration(milliseconds: 500),
                        top: state.topCard[i].cardPostion.$1,
                        left: 1920 / 2 - 80,
                        curve: Curves.easeInOut,
                        child: AnimatedRotation(
                            duration: const Duration(milliseconds: 500),
                            turns: state.topCard[i].cardRotaion,
                            curve: Curves.easeInOut,
                            child: UnoCardModel(
                              card: state.topCard[i].card,
                              height: state.topCard[i].cardHeight,
                            ))),
                  },
                  for (var card in getMainPlayerCards(ref)) ...{card},
                  // getMainPlayerCards(ref) ?? Text("NULL"),
                  // for (var i = 0; i < state.cards.length; i++) ...{
                  //   AnimatedPositioned(
                  //     key: state.cards[i].key,
                  //     height: state.cards[i].cardHeight,
                  //     width: state.cards[i].cardHeight / 1.8,
                  //     duration: const Duration(milliseconds: 500),
                  //     top: (state.cards[i].cardPostion.$1),
                  //     left: (state.cards[i].cardPostion.$2),
                  //     curve: Curves.easeInOut,
                  //     child: AnimatedRotation(
                  //       duration: const Duration(milliseconds: 200),
                  //       curve: Curves.easeInOut,
                  //       turns: state.cards[i].cardRotaion,
                  //       child: LayoutBuilder(
                  //         builder: (context, BoxConstraints constraints) {
                  //           return UnoCardModel(
                  //             card: state.cards[i].card,
                  //             onPressed: () {
                  //               print("HI");
                  //               final card = state.cards[i];
                  //               if (!state.isFirstTap) {
                  //                 stateNotifier.makeBigForSelection(card.key);
                  //               }
                  //               if (state.isFirstTap &&
                  //                   state.cards[i].isSelected) {
                  //                 stateNotifier.removeCard(card.key);
                  //               }
                  //               if (state.isFirstTap &&
                  //                   !state.cards[i].isSelected) {
                  //                 stateNotifier.restPlayerCards();
                  //                 stateNotifier.makeBigForSelection(card.key);
                  //               }
                  //               print(MediaQuery.of(context).size.height);
                  //               print(state.cards[i].cardHeight);
                  //               print(constraints.maxHeight);
                  //               // stateNotifier.makeBigForSelection(card.key);
                  //             },
                  //             height: constraints.maxHeight,
                  //           );
                  //         },
                  //       ),
                  //     ),
                  //   ),
                  // },
                  Center(
                    child: ElevatedButton(
                        onPressed: () {
                          stateNotifier.shiftLeftCards();
                        },
                        child: Text("Press")),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
