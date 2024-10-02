import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/src/helper/helper.dart';
import 'package:uno_flutter_ui2/src/page/game_page.dart';

import 'src/graphql/mutations.graphql.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final createGame = useMutation$CreateRoom();
    final joinGame = useMutation$JoinGame();

    final nameController = useTextEditingController();
    final joinroomController = useTextEditingController();
    // final createroomController = useTextEditingController();
    final createRoom = useState(false);
    final joinRoom = useState(true);
    AudioPlayer audioPlayer = AudioPlayer();
    useQueryErrorSnackbar(createGame.result, ref);
    useQueryErrorSnackbar(joinGame.result, ref);

    useAsyncEffect(() {
      if (joinGame.result.parsedData != null) {
        final token = joinGame.result.parsedData!.join;
        ref.read(tokenProvider.notifier).state = token;
        ref.read(nameProvider.notifier).state = nameController.text;

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Gamepage()),
        );
      }
      return Future.value();
    }, [joinGame.result.parsedData]);

    useAsyncEffect(() {
      if (createGame.result.parsedData != null) {
        final roomId = createGame.result.parsedData!.createRoom.id;
        joinroomController.text = roomId;
        createRoom.value = true;
        joinRoom.value = false;
      }
      return Future.value();
    }, [createGame.result.parsedData]);

    ref.listen(
      scaffoldMessageProvider,
      (_, curr) {
        final messenger = ScaffoldMessenger.of(context);
        messenger.clearSnackBars();
        if (curr.type == SnackBarType.error) {
          messenger.showSnackBar(SnackBar(
            content: Text(
              curr.message,
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.red,
          ));
        } else {
          messenger.showSnackBar(SnackBar(
            backgroundColor: Colors.white,
            behavior: SnackBarBehavior.floating,
            content: Text(
              curr.message,
            ),
          ));
        }
      },
    );

    return Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
        fit: BoxFit.fill,
        image: AssetImage('assets/bg.jpg'),
      )),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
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
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ConstrainedBox(
                      constraints:
                          const BoxConstraints(maxHeight: 200, maxWidth: 300),
                      child: TextField(
                        textAlign: TextAlign.center,
                        controller: nameController,
                        maxLength: 6,
                        cursorColor: Colors.white,
                        decoration: InputDecoration(
                          counterText: "",
                          fillColor: const Color(0xFF4C0D78),
                          filled: true,
                          hintText: "Your Name",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                                width: 4,
                                color: Colors
                                    .black), // Border color when not focused
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                                width: 4,
                                color:
                                    Colors.black), // Border color when focused
                          ),
                        ),
                      )),
                  joinRoom.value
                      ? const SizedBox(
                          height: 20,
                        )
                      : Container(),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (joinRoom.value)
                        ElevatedButton(
                          onPressed: createGame.result.isLoading
                              ? null
                              : () {
                                  audioPlayer
                                      .play(AssetSource('button_click.mp3'));
                                  if (nameController.text.isEmpty) {
                                    ref
                                        .read(scaffoldMessageProvider.notifier)
                                        .state = SnackBarClas(
                                      type: SnackBarType.error,
                                      message: 'Player name cannot be empty.',
                                    );
                                  } else if (nameController.text.length > 6) {
                                    ref
                                        .read(scaffoldMessageProvider.notifier)
                                        .state = SnackBarClas(
                                      type: SnackBarType.error,
                                      message:
                                          'Player name cannot be greater than 6.',
                                    );
                                  } else {
                                    createGame.runMutation();
                                  }
                                },
                          child: const Text(
                            'Create Room',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      if (!joinRoom.value)
                        ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 200,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                readOnly: createRoom.value,
                                controller: joinroomController,
                                textAlign: TextAlign.center,
                                cursorColor: Colors.white,
                                maxLength: 4,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  counterText: "",
                                  contentPadding: EdgeInsets.zero,
                                  hintText: "Enter Room Id",
                                ),
                              ),
                              Transform.translate(
                                offset: const Offset(0, -8),
                                child: Container(
                                  height: 2,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        audioPlayer.play(AssetSource('button_click.mp3'));
                        if (nameController.text.isEmpty) {
                          ref.read(scaffoldMessageProvider.notifier).state =
                              SnackBarClas(
                            type: SnackBarType.error,
                            message: 'Player name cannot be empty.',
                          );
                        } else if (nameController.text.length > 6) {
                          ref.read(scaffoldMessageProvider.notifier).state =
                              SnackBarClas(
                            type: SnackBarType.error,
                            message: 'Player name cannot be greater than 6.',
                          );
                        } else {
                          FocusManager.instance.primaryFocus?.unfocus();
                          if (!joinRoom.value &&
                              _joinGame(ref, joinGame, nameController.text,
                                  joinroomController.text) &&
                              !joinRoom.value) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Gamepage()),
                            );
                          }
                          if (joinRoom.value) {
                            joinRoom.value = false;
                          }
                        }
                      },
                      child: Text(
                        joinRoom.value
                            ? 'Join Room'
                            : '           Play            ',
                        style: const TextStyle(color: Colors.white),
                      )),
                  const SizedBox(
                    height: 10,
                  ),
                  createRoom.value
                      ? SizedBox(
                          width: 250,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () async {
                                  await Clipboard.setData(ClipboardData(
                                      text: joinroomController.text));
                                },
                                child: const Text('Copy',
                                    style: TextStyle(color: Colors.white)),
                              ),
                              const Text("OR"),
                              ElevatedButton(
                                onPressed: () async {
                                  audioPlayer
                                      .play(AssetSource('button_click.mp3'));
                                  joinRoom.value = true;
                                  createRoom.value = false;
                                  joinroomController.text = '';
                                },
                                child: const Text('Back',
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ],
                          ),
                        )
                      : joinRoom.value
                          ? Container()
                          : ElevatedButton(
                              onPressed: () async {
                                audioPlayer
                                    .play(AssetSource('button_click.mp3'));
                                joinRoom.value = true;
                                createRoom.value = false;
                                joinroomController.text = '';
                              },
                              child: const Text('Back',
                                  style: TextStyle(color: Colors.white)),
                            ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

bool _joinGame(WidgetRef ref, Mutation$JoinGame$HookResult joinGame,
    String name, String roomId) {
  if (name != '' &&
      roomId != '' &&
      ref.read(nameProvider) == name &&
      ref.read(roomProvider) == roomId) {
    return true;
  }
  ref.read(roomProvider.notifier).state = roomId;
  joinGame.runMutation(Variables$Mutation$JoinGame(name: name, roomID: roomId));

  return false;
}
