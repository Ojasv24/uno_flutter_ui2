import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/src/graphql/mutations.graphql.dart';
import 'package:uno_flutter_ui2/src/page/components/widgets/player_info_widget.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class PlayerMeetPage extends HookConsumerWidget {
  const PlayerMeetPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final start = useMutation$StartGame();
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () async {
                        print(state.id);
                        await Clipboard.setData(
                            ClipboardData(text: state.id.toString()));
                      },
                      child: const Text('Copy Room ID',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const Text(
                    "OUNO",
                    style: TextStyle(fontSize: 70),
                  ),
                  SizedBox(
                    width: 100,
                  )
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < state.otherPlayers.length; i++) ...{
                    const SizedBox(
                      width: 10,
                    ),
                    Column(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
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
                              "https://api.dicebear.com/9.x/bottts/svg?seed=${state.otherPlayers[i].name}"),
                        ),
                        const SizedBox(
                            height:
                                8), // Optional: Add space between container and text
                        Material(
                          color: Colors.transparent,
                          child: Text(
                            state.otherPlayers[i]
                                .name, // Assuming each player has a name property
                            style: TextStyle(
                              color: ref.read(nameProvider) ==
                                      state.otherPlayers[i].name
                                  ? Colors.amber
                                  : Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  }
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0x0000ff4c),
                  ),
                  onPressed: () {
                    state.audioPlayer.play(AssetSource('button_click.mp3'));

                    start.runMutation();
                  },
                  child: const Text(
                    'Start Game',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Text(
                "1. Minimum 2 Players Required And Maximum 5 Players can play (Including You)",
              ),
              Text(
                "2. All Uno game rules are same , except there are few changes 😛(which are my rules)",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
