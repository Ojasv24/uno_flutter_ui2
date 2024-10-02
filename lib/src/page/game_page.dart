import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/page/components/center_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/main_player_cards.dart';
import 'package:uno_flutter_ui2/src/page/components/other_player.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/keep_play_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/pick_card_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/pick_up_count.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/rotation_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/white_board.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/shift_card_widget.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/wild_card_selection.dart';
import 'package:uno_flutter_ui2/src/page/player_meet_page.dart';
import 'package:uno_flutter_ui2/src/page/winner_page.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/color_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc_listen.dart';

import 'components/pick_cards.dart';

import 'components/widgets/popup_animation_widget.dart';

class Gamepage extends HookConsumerWidget {
  const Gamepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);

    final pick = useMutation$PickCard();
    final move = useMutation$Move();
    final keep = useMutation$KeepCard();

    void runMoveMutations(String id, Enum$Color color) {
      move.runMutation(Variables$Mutation$Move(cardId: id, cardColor: color));
    }

    return state.isGameStarted
        ? state.winnerName == null
            ? PopScope(
                onPopInvoked: (didPop) {
                  if (didPop) {
                    stateNotifier.clearState();
                  }
                },
                child: SafeArea(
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
                              image: AssetImage('assets/bg.jpg'),
                              fit: BoxFit.fill)),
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
                              const WildCardSelection(),
                              const PickCountWidget(),
                              const ShiftCardWidget(),
                              const KeepPlayWidget(),
                              const PopupAnimationWidget(),
                              AnimatedPositioned(
                                  top: state.validmoves.isEmpty &&
                                          stateNotifier.myTurn()
                                      ? 150
                                      : -200,
                                  left: 450,
                                  curve: Curves.easeInOutBack,
                                  duration: Durations.extralong2,
                                  child: const Icon(
                                      Icons.arrow_downward_rounded,
                                      size: 200)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ))
            : const WinnerPage()
        : const PlayerMeetPage();
  }
}
