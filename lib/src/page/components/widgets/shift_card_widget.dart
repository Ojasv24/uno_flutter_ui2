import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/back_card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/main_player_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class ShiftCardWidget extends HookConsumerWidget {
  const ShiftCardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
    return Stack(
      children: [
        Positioned(
            top: playerCardCenterY - 100,
            left: playerCardCenterX - 430,
            child: AnimatedScale(
                duration: const Duration(milliseconds: 200),
                scale: state.cards.length < 16 ? 0 : 1,
                child: GestureDetector(
                  child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: RotatedBox(
                        quarterTurns: 2,
                        child: SvgPicture.asset(
                          'assets/right_arrow.svg',
                          width: 80,
                          height: 80,
                        ),
                      )),
                  onTap: () {
                    stateNotifier.shiftLeftCards();

                    stateNotifier.validCardPosition(state.validmoves);
                  },
                ))),
        Positioned(
            top: playerCardCenterY - 100,
            left: playerCardCenterX + 600,
            child: AnimatedScale(
                duration: const Duration(milliseconds: 200),
                scale: state.cards.length < 16 ? 0 : 1,
                child: GestureDetector(
                  child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: SvgPicture.asset(
                        'assets/right_arrow.svg',
                        width: 80,
                        height: 80,
                      )),
                  onTap: () {
                    stateNotifier.shiftRightCards();
                    stateNotifier.validCardPosition(state.validmoves);
                  },
                ))),
      ],
    );
  }
}
