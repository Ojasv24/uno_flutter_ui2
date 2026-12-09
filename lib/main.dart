import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/client.dart';
import 'package:uno_flutter_ui2/home_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';


void main() {
  runApp(const ProviderScope(
    child: MyApp(),
  ));
}

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    AudioPlayer audioPlayer = AudioPlayer();

    playMusicInLoop() async {
      await audioPlayer.setReleaseMode(ReleaseMode.loop);
      await audioPlayer.play(AssetSource('MainMusic.mp3'));
    }

    playMusicInLoop();
    return GraphQLProvider(
      client: ref.watch(clientNotifierProvider),
      child: MaterialApp(
          title: 'OUNO',
          theme: ThemeData(
              fontFamily: GoogleFonts.titanOne().fontFamily,
              primarySwatch: Colors.blue,
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: Colors.black, width: 2),
                  backgroundColor: const Color(0xFFD97224),
                ),
              ),
              colorScheme: const ColorScheme.dark()),
          home: const HomePage()),
    );
  }
}
