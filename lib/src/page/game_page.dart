import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/page/components/center_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/main_player_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/other_player.dart';
import 'package:uno_flutter_ui2/src/page/components/white_board.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';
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
                  const WhiteBoard(
                    top: 1080 - 200,
                    left: 1920 / 2 - 500,
                    width: 1000,
                    height: 200,
                  ),
                  Positioned(
                    top: 1080 - 200,
                    left: 100,
                    child: Transform.rotate(
                      angle: pi / 2,
                      child: Container(
                        color: Colors.white,
                        child: UnoCardModel(
                          card: Fragment$CardFragmnet(
                            color: Enum$Color.RED,
                            id: '1',
                            number: '2',
                            cardType: Enum$CardType.NUMBER_CARD,
                          ),
                          height: 220,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 1080 - 500,
                    left: 100,
                    child: Transform.rotate(
                        angle: 0,
                        child: Container(
                          color: Colors.red,
                          width: 100,
                          height: 100,
                        )),
                  ),
                  Container(
                    color: Colors.red,
                    width: 100,
                    height: 100,
                  ),
                  ...getCenterCards(ref),
                  ...getMainPlayerCards(ref),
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
