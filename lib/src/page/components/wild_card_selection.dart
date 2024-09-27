import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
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
            left: centerCardY,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                child: ElevatedButton(
                  onPressed: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.YELLOW);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.YELLOW);
                  },
                  child: const Text(
                    "Yellow",
                    style: TextStyle(fontSize: 50, color: Colors.yellow),
                  ),
                ),
              ),
            )),
        Positioned(
            top: centerCardX + 100,
            left: centerCardY - 300,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                child: ElevatedButton(
                  onPressed: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.GREEN);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.GREEN);
                  },
                  child: const Text(
                    "Green",
                    style: TextStyle(fontSize: 50, color: Colors.green),
                  ),
                ),
              ),
            )),
        Positioned(
            top: centerCardX + 100,
            left: centerCardY + 250,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                child: ElevatedButton(
                  onPressed: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.RED);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.RED);
                  },
                  child: const Text(
                    "Red",
                    style: TextStyle(fontSize: 50, color: Colors.red),
                  ),
                ),
              ),
            )),
        Positioned(
            top: centerCardX + 300,
            left: centerCardY,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: state.wildCardPlayed ? 1 : 0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 500),
                scale: state.wildCardPlayed ? 1 : 0,
                child: ElevatedButton(
                  onPressed: () {
                    runMoveMutations(
                        state.topCard.last.card.id, Enum$Color.BLUE);
                    stateNotifier.wildCardChangeTopCardColor(Enum$Color.BLUE);
                  },
                  child: const Text(
                    "Blue",
                    style: TextStyle(fontSize: 50, color: Colors.blue),
                  ),
                ),
              ),
            )),
      ],
    );
  }
}
