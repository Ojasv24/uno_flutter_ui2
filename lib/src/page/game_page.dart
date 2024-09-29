import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/model/card_model.dart';
import 'package:uno_flutter_ui2/src/page/components/center_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/main_player_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/other_player.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/keep_play_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/pick_card_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/pick_up_count.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/player_info_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/rotation_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/white_board.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/shift_card_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/wild_card_selection.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/center_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/color_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/main_player_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/other_player_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'components/pick_cards.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'components/widgets/popup_animation_widget.dart';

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
            stateNotifier.validCardPosition(state.validmoves);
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
                  const RotationWidget(),
                  ...getMainPlayerCards(ref),
                  ...getPickCards(ref),
                  Positioned(
                    top: 300,
                    left: 500,
                    child: GestureDetector(
                      onTap: () {
                        pick.runMutation();
                      },
                      child: const PickCardWidget(),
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
                  const WildCardSelection(),
                  const PickCountWidget(),
                  const ShiftCardWidget(),
                  const KeepPlayWidget(),
                  const PopupAnimationWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
