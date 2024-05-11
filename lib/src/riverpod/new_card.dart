import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';

part 'new_card.freezed.dart';

@freezed
class NewCard with _$NewCard {
  factory NewCard({
    required Fragment$CardFragmnet card,
    required (double x, double y) cardPostion,
    required double cardRotaion,
    required double cardHeight,
    required double cardWidth,
    required bool isSelected,
    required Key key,
  }) = _NewCard;
}




