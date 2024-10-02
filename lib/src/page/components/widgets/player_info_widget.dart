import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/model/uno_colors.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/center_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class PlayerInfoWidget extends HookConsumerWidget {
  const PlayerInfoWidget({
    super.key,
    required this.topForBox,
    required this.leftForBox,
    required this.topForSmallBox,
    required this.leftForSmallBox,
    required this.name,
    required this.cardCount,
  });
  final double topForBox;
  final double leftForBox;

  final double topForSmallBox;
  final double leftForSmallBox;

  final String name;
  final int cardCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);

    return Stack(
      children: [
        Positioned(
          top: topForBox,
          left: leftForBox,
          child: Column(
            children: [
              Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.red,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 5,

                        offset:
                            const Offset(20, 20), // changes position of shadow
                      )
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
                      "https://api.dicebear.com/9.x/bottts/svg?seed=$name")),
              Material(
                color: Colors.transparent,
                child: Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: topForSmallBox,
          left: leftForSmallBox,
          child: Material(
            color: Colors.transparent,
            child: Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.white,
              ),
              child: Center(
                child: Text(
                  cardCount.toString(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 50,
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
