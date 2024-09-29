import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/model/uno_colors.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/center_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class PopupAnimationWidget extends HookConsumerWidget {
  const PopupAnimationWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);

    return state.topCard.isEmpty
        ? Container()
        : Positioned(
            top: centerCardX - 100,
            left: centerCardY - 150,
            child: getPopUpCard(state));
  }

  Widget getPopUpCard(RoomState state) {
    final topCardType = state.topCard.last.card.cardType;
    final color = unoColors[state.topCard.last.card.color];
    return AnimatedScale(
      scale: state.playPopUpAnimation ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutBack,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (topCardType == Enum$CardType.REVERSE_CARD)
            Icon(
              Icons.sync_outlined,
              color: color,
              size: 500,
            ),
          if (topCardType == Enum$CardType.SKIP_CARD)
            Icon(
              Icons.block_rounded,
              color: color,
              size: 500,
            ),
        ],
      ),
    );
  }
}
