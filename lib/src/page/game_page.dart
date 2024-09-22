import 'dart:math';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/page/components/center_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/main_player_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/other_player.dart';
import 'package:uno_flutter_ui2/src/page/components/white_board.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/new_player.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc_listen.dart';

import '../riverpod/constants/main_player_cards_constants.dart';
import '../riverpod/new_card.dart';
import 'components/pick_cards.dart';

class Gamepage extends HookConsumerWidget {
  const Gamepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
    final start = useMutation$StartGame();
    final pick = useMutation$PickCard();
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
                  ...getCenterCards(ref),
                  ...getMainPlayerCards(ref),
                  ...getPickCards(ref),
                  Positioned(
                      top: 300,
                      left: 500,
                      child: ElevatedButton(
                        onPressed: () {
                          // stateNotifier.pickOtherPlayerCards(
                          //     10, state.players.first);
                          pick.runMutation();
                        },
                        child: const Text(
                          "Pick Card",
                          style: TextStyle(fontSize: 32),
                        ),
                      )),
                  Center(
                    child:
                        ElevatedButton(onPressed: () {}, child: Text("Start")),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Column(
                      children: [
                        state.pickedCards.isNotEmpty
                            ? Text(
                                state.pickedCards.first.cardPostion.toString())
                            : Text("No card"),
                        Text(playerCardCenterX.toString() +
                            " " +
                            playerCardCenterY.toString()),
                        Text(ref.watch(roomProvider)),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: ElevatedButton(
                        child: Text("Start"),
                        onPressed: () {
                          start.runMutation();
                        }),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
