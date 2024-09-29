import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/model/uno_colors.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/center_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class WildCardSelection extends HookConsumerWidget {
  const WildCardSelection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
    final move = useMutation$Move();
    void runMoveMutations(String id, Enum$Color color) {
      move.runMutation(Variables$Mutation$Move(cardId: id, cardColor: color));
    }

    return Stack(
      children: [
        Positioned(
            top: centerCardX - 100,
            left: centerCardY - 100,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              curve: Curves.easeInOutBack,
              // opacity: 1,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                curve: Curves.easeInOutBack,
                // scale: 1,
                child: GestureDetector(
                  onTap: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.YELLOW);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.YELLOW);
                  },
                  child: SvgPicture.asset(
                    "assets/wild_card_part.svg",
                    width: 200,
                    height: 200,
                    colorFilter: ColorFilter.mode(
                      unoColors[Enum$Color.YELLOW]!,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            )),
        Positioned(
            top: centerCardX - 100,
            left: centerCardY + 80,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              curve: Curves.easeInOutBack,
              // opacity: 1,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                curve: Curves.easeInOutBack,
                // scale: 1,
                child: GestureDetector(
                  onTap: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.RED);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.RED);
                  },
                  child: RotatedBox(
                    quarterTurns: 1,
                    child: SvgPicture.asset(
                      "assets/wild_card_part.svg",
                      width: 200,
                      height: 200,
                      colorFilter: ColorFilter.mode(
                        unoColors[Enum$Color.RED]!,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            )),
        Positioned(
            top: centerCardX + 80,
            left: centerCardY + 80,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              curve: Curves.easeInOutBack,
              // opacity: 1,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                curve: Curves.easeInOutBack,
                // scale: 1,
                child: GestureDetector(
                  onTap: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.GREEN);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.GREEN);
                  },
                  child: RotatedBox(
                    quarterTurns: 2,
                    child: SvgPicture.asset(
                      "assets/wild_card_part.svg",
                      width: 200,
                      height: 200,
                      colorFilter: ColorFilter.mode(
                        unoColors[Enum$Color.GREEN]!,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            )),
        Positioned(
            top: centerCardX + 80,
            left: centerCardY - 100,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              curve: Curves.easeInOutBack,
              // opacity: 1,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                curve: Curves.easeInOutBack,
                // scale: 1,
                child: GestureDetector(
                  onTap: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.BLUE);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.BLUE);
                  },
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: SvgPicture.asset(
                      "assets/wild_card_part.svg",
                      width: 200,
                      height: 200,
                      colorFilter: ColorFilter.mode(
                        unoColors[Enum$Color.BLUE]!,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            )),
      ],
    );
  }
}
