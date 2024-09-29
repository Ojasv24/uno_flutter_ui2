import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/src/model/back_card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/center_cards_constants.dart';
import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class PickCountWidget extends HookConsumerWidget {
  const PickCountWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final pickCount = state.pickCount;
    var scale = 0.0;
    Color? color = const Color(0xFF4C0D78);
    double fontsize = 40;
    if (pickCount > 0 && pickCount < 4) {
      scale = 1.2;
    } else if (pickCount >= 4 && pickCount < 7) {
      scale = 1.4;
      fontsize = 50;
      color = Colors.amber[700];
    } else if (pickCount >= 7 && pickCount < 10) {
      scale = 1.6;
      fontsize = 60;
      color = const Color.fromARGB(255, 255, 153, 0);
    } else if (pickCount >= 10) {
      scale = 1.8;
      fontsize = 70;
      color = Colors.red;
    }

    return Positioned(
      top: centerCardX - 100,
      left: centerCardY - 50,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          AnimatedScale(
            scale: scale,
            curve: Curves.easeIn,
            duration: const Duration(milliseconds: 200),
            child: SvgPicture.asset(
              "assets/pick_up_count.svg",
              colorFilter: ColorFilter.mode(color!, BlendMode.srcIn),
            ),
          ),
          pickCount > 0
              ? Material(
                  color: Colors.transparent,
                  child: AnimatedFlipCounter(
                    duration: const Duration(milliseconds: 200),
                    value: state.pickCount,
                    prefix: "+",
                    textStyle: TextStyle(
                      fontSize: fontsize,
                      color: Colors.white,
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }
}
