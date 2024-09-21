import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';

class OtherPlayerConstants {
  double top, left, width, height, cardHeight;
  bool isVertical, isLeft;

  OtherPlayerConstants({
    required this.top,
    required this.left,
    required this.width,
    required this.height,
    required this.cardHeight,
    required this.isVertical,
    required this.isLeft,
  });
}

const otherPlayerCardHeight = 180.0;
const otherPlayerCardWidth = 120.0;

final twoPlayerPostitons = [
  OtherPlayerConstants(
    top: 100,
    left: screenWidth / 2 - 500 / 2,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
  ),
];

final threePlayerPostitons = [
  OtherPlayerConstants(
    top: 100,
    left: 240,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
  ),
  OtherPlayerConstants(
    top: 100,
    left: screenWidth - 500 - 240,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
  )
];

final fourPlayerPostitons = [
  OtherPlayerConstants(
    top: screenHeight / 2 - 220,
    left: 100,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: true,
  ),
  OtherPlayerConstants(
    top: 100,
    left: screenWidth / 2 - 500 / 2,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
  ),
  OtherPlayerConstants(
    top: screenHeight / 2 - 220,
    left: screenWidth - 120 - otherPlayerCardHeight,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: false,
  ),
];

final fivePlayerPostitons = [
  OtherPlayerConstants(
    top: screenHeight / 2 - 280,
    left: 100,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: true,
  ),
  OtherPlayerConstants(
    top: 50,
    left: 340,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
  ),
  OtherPlayerConstants(
    top: 50,
    left: screenWidth - 500 - 420,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
  ),
  OtherPlayerConstants(
    top: screenHeight / 2 - 280,
    left: screenWidth - 120 - otherPlayerCardHeight,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: false,
  ),
];
