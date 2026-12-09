import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/player_info_widget.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class WinnerPage extends HookConsumerWidget {
  const WinnerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final stateNotifier = ref.watch(roomStateBlocProvider.notifier);
    final restart = useMutation$RestartGame();
    stateNotifier.playerWinSound();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/bg.jpg'), fit: BoxFit.fill),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text(
                "OUNO",
                style: TextStyle(fontSize: 70),
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Column(
                  children: [
                    const Text("Winner", style: TextStyle(fontSize: 20)),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.red,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 0.5,
                            offset: const Offset(
                                0.5, 0.5), // changes position of shadow
                          ),
                        ],
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.center,
                          colors: [
                            Color(0xFFD9D9D9),
                            Color(0xFFED24FF),
                          ],
                        ),
                      ),
                      child: SvgPicture.network(
                          "https://api.dicebear.com/9.x/bottts/svg?seed=${state.winnerName}"),
                    ),
                    const SizedBox(
                        height:
                            3), // Optional: Add space between container and text
                    Material(
                      color: Colors.transparent,
                      child: Text(
                        state
                            .winnerName!, // Assuming each player has a name property
                        style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0x0000ff4c),
                  ),
                  onPressed: () {
                    // stateNotifier.clearState();
                    restart.runMutation();
                  },
                  child: const Text(
                    'Restart Game',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
