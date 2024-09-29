import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';

class OtherPlayerConstants {
  double top,
      left,
      width,
      height,
      cardHeight,
      topForBox,
      leftForBox,
      topForSmallBox,
      leftForSmallBox;
  bool isVertical, isLeft;

  OtherPlayerConstants({
    required this.top,
    required this.left,
    required this.width,
    required this.height,
    required this.cardHeight,
    required this.isVertical,
    required this.isLeft,
    required this.topForBox,
    required this.leftForBox,
    required this.topForSmallBox,
    required this.leftForSmallBox,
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
    topForBox: 100,
    leftForBox: screenWidth / 2 + 300,
    topForSmallBox: 100,
    leftForSmallBox: screenWidth / 2 + 460,
  ),
];

final threePlayerPostitons = [
  OtherPlayerConstants(
    top: 100,
    left: 240 + 120,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
    topForBox: 100,
    leftForBox: 180,
    topForSmallBox: 100,
    leftForSmallBox: 90,
  ),
  OtherPlayerConstants(
    top: 100,
    left: screenWidth - 500 - 360,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
    topForBox: 100,
    leftForBox: screenWidth - 330,
    topForSmallBox: 100,
    leftForSmallBox: screenWidth - 170,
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
    topForBox: screenHeight / 2 - 280 + 600,
    leftForBox: 100,
    topForSmallBox: screenHeight / 2 - 280 + 600,
    leftForSmallBox: 260,
  ),
  OtherPlayerConstants(
    top: 100,
    left: screenWidth / 2 - 500 / 2,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
    topForBox: 100,
    leftForBox: screenWidth / 2 + 300,
    topForSmallBox: 100,
    leftForSmallBox: screenWidth / 2 + 460,
  ),
  OtherPlayerConstants(
    top: screenHeight / 2 - 220,
    left: screenWidth - 120 - otherPlayerCardHeight,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: false,
    topForBox: screenHeight / 2 - 280 + 600,
    leftForBox: screenWidth - 120 - otherPlayerCardHeight,
    topForSmallBox: screenHeight / 2 - 280 + 600,
    leftForSmallBox: screenWidth - 120 - otherPlayerCardHeight - 90,
  ),
];

final fivePlayerPostitons = [
  OtherPlayerConstants(
    top: screenHeight / 2 - 220,
    left: 100,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: true,
    topForBox: screenHeight / 2 - 280 + 600,
    leftForBox: 100,
    topForSmallBox: screenHeight / 2 - 280 + 600,
    leftForSmallBox: 260,
  ),
  OtherPlayerConstants(
    top: 100,
    left: 340,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
    topForBox: 100,
    leftForBox: 180,
    topForSmallBox: 100,
    leftForSmallBox: 90,
  ),
  OtherPlayerConstants(
    top: 100,
    left: screenWidth - 500 - 360,
    width: 500,
    height: 120,
    cardHeight: otherPlayerCardHeight,
    isVertical: false,
    isLeft: false,
    topForBox: 100,
    leftForBox: screenWidth - 330,
    topForSmallBox: 100,
    leftForSmallBox: screenWidth - 170,
  ),
  OtherPlayerConstants(
    top: screenHeight / 2 - 220,
    left: screenWidth - 120 - otherPlayerCardHeight,
    width: 120,
    height: 500,
    cardHeight: otherPlayerCardHeight,
    isVertical: true,
    isLeft: false,
    topForBox: screenHeight / 2 - 280 + 600,
    leftForBox: screenWidth - 120 - otherPlayerCardHeight,
    topForSmallBox: screenHeight / 2 - 280 + 600,
    leftForSmallBox: screenWidth - 120 - otherPlayerCardHeight - 90,
  ),
];
