import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:uno_flutter_ui2/src/riverpod/models/new_card.dart';

part 'new_player.freezed.dart';

@freezed
class NewPlayer with _$NewPlayer {
  factory NewPlayer({
    required Fragment$PlayerFragment playerInfo,
    required (double, double) postion,
    required ({
      double width,
      double height,
      double top,
      double left
    }) whiteBoxSize,
    required ({
      double topForBox,
      double leftForBox,
      double topForSmallBox,
      double leftForSmallBox,
    }) playerInfoTab,
    required int cardCount,
    required IList<NewCard> cards,
    required bool isVertical,
    required Key key,
    required double cardHeight,
    required bool isMyTurn,
  }) = _NewPlayer;
}
