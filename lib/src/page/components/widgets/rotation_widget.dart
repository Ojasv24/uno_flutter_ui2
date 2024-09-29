import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/model/uno_colors.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/center_cards_constants.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/rotation_constansts.dart';
import 'package:uno_flutter_ui2/src/riverpod/rotation_color_bloc.dart';
import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

class RotationWidget extends HookConsumerWidget {
  const RotationWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomStateBlocProvider);
    final rotationColorState = ref.watch(rotationColorBlocProvider);
    final rotationColorStateNotifier =
        ref.watch(rotationColorBlocProvider.notifier);

    final controller = useAnimationController(
      duration: const Duration(seconds: 20),
    );
    final colorController = useAnimationController(
      duration: const Duration(seconds: 1),
    );
    Future(() {
      rotationColorStateNotifier.changeColor(state.topCard.isEmpty
          ? null
          : unoColors[state.topCard.last.card.color]);
    });
    final colorTween = ColorTween(
      begin: rotationColorState.prevousColor,
      end: rotationColorState.currentColor,
    );

    final colorAnimation = useAnimation(
      colorTween.animate(colorController),
    );
    Future(() {
      if (state.gameDirection != rotationColorState.currentDirection) {
        rotationColorStateNotifier.changeDirection(state.gameDirection);
      }
    });

    final animation = rotationColorState.isForward
        ? Tween<double>(begin: 1, end: 0).animate(controller)
        : Tween<double>(begin: 0, end: 1).animate(controller);
    controller.repeat();
    return Positioned(
      top: rotationCenterX,
      left: rotationCenterY,
      child: Opacity(
        opacity: 0.3,
        child: RotationTransition(
          alignment: Alignment.center,
          turns: animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                    left: rotationColorState.isForward ? 0 : 55),
                child: Transform.flip(
                  flipX: !rotationColorState.isForward,
                  child: SvgPicture.asset(
                    "assets/loading.svg",
                    height: rotationCenterHeight,
                    width: rotationCenterWidth,
                    colorFilter: ColorFilter.mode(
                      colorAnimation!,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: rotationColorState.isForward ? 55 : 0),
                child: Transform.flip(
                  flipX: rotationColorState.isForward,
                  flipY: true,
                  child: SvgPicture.asset(
                    "assets/loading.svg",
                    height: rotationCenterHeight,
                    width: rotationCenterWidth,
                    colorFilter: ColorFilter.mode(
                      colorAnimation,
                      BlendMode.srcIn,
                    ),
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
