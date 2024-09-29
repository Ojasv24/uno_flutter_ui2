import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uno_flutter_ui2/schema.graphql.dart';
import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
import 'package:icon_decoration/icon_decoration.dart';

Widget getCardIcon(Fragment$CardFragmnet card, double fontsize,
    [String cardNumber = '1', Color? color = Colors.white]) {
  final cardType = card.cardType;
  TextStyle style = TextStyle(
    fontSize: fontsize,
    color: color,
    fontWeight: FontWeight.bold,
    fontFamily: GoogleFonts.merriweatherSans().fontFamily,
  );
  TextStyle foregroudStyle = TextStyle(
    fontSize: fontsize,
    foreground: Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..color = Colors.black,
    fontFamily: GoogleFonts.merriweatherSans().fontFamily,
  );
  final iconSize = fontsize * 1.1;
  if (cardType == Enum$CardType.DRAW_TWO_CARD) {
    return Stack(
      children: [
        Text("+2", style: foregroudStyle),
        Text('+2', style: style),
      ],
    );
  }
  if (cardType == Enum$CardType.CHOOSE_COLOR) {
    return Transform.rotate(
      angle: -0.2,
      child: Text(
        card.color.name,
        style: TextStyle(fontSize: 13, color: color),
      ),
    );
  }
  if (cardType == Enum$CardType.NUMBER_CARD) {
    return Stack(
      children: [
        Text(cardNumber, style: foregroudStyle),
        Text(cardNumber, style: style),
      ],
    );
  }
  if (cardType == Enum$CardType.SKIP_CARD) {
    return DecoratedIcon(
      icon: Icon(
        Icons.block_outlined,
        color: style.color,
        size: iconSize,
      ),
      decoration: const IconDecoration(border: const IconBorder(width: 7)),
    );
  }
  if (cardType == Enum$CardType.REVERSE_CARD) {
    return DecoratedIcon(
      icon: Icon(
        Icons.sync_outlined,
        color: style.color,
        size: iconSize,
      ),
      decoration: const IconDecoration(border: IconBorder(width: 7)),
    );
  }

  if (cardType == Enum$CardType.WILD_CARD) {
    return Stack(
      children: [
        Text('W', style: foregroudStyle),
        Text('W', style: style),
      ],
    );
  }
  if (cardType == Enum$CardType.WILD_DRAW_FOUR_CARD) {
    return Stack(
      children: [
        // Text('W+4', style: foregroudStyle),
        Text('W+4', style: style.copyWith(fontSize: fontsize * 0.8)),
      ],
    );
  }
  return const Text(' ');
}
