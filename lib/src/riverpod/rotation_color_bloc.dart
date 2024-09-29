import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/model/uno_colors.dart';

part 'rotation_color_bloc.g.dart';
part 'rotation_color_bloc.freezed.dart';

@freezed
class RotationColorState with _$RotationColorState {
  const factory RotationColorState({
    required Color currentColor,
    required Color prevousColor,
    required bool isForward,
    required Enum$Direction currentDirection,
  }) = _RotationColorState;
}

@riverpod
class RotationColorBloc extends _$RotationColorBloc {
  @override
  RotationColorState build() {
    return RotationColorState(
      currentColor: unoColors[Enum$Color.BLUE]!,
      prevousColor: unoColors[Enum$Color.BLUE]!,
      isForward: true,
      currentDirection: Enum$Direction.FORWARD,
    );
  }

  void changeColor(Color? color) {
    if (color == null) return;
    state = state.copyWith(
      currentColor: color,
      prevousColor: state.currentColor,
    );
  }

  void changeDirection(Enum$Direction gameDirection) {
    state = state.copyWith(
      isForward: !state.isForward,
      currentDirection: gameDirection,
    );
  }
}
