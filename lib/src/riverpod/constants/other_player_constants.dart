import 'package:uno_flutter_ui2/src/riverpod/constants/screen_constants.dart';

class OtherPlayerConstants {
  double top, left, width, height, cardHeight;
  bool isVertical;

  OtherPlayerConstants({
    required this.top,
    required this.left,
    required this.width,
    required this.height,
    required this.cardHeight,
    required this.isVertical,
  });
}

final twoPlayerPostitons = [
  OtherPlayerConstants(
      top: screenHeight / 2 - 220,
      left: 100,
      width: 120,
      height: 500,
      cardHeight: 190,
      isVertical: true)
];

final threePlayerPostitons = [
  OtherPlayerConstants(
      top: 100,
      left: 240,
      width: 500,
      height: 120,
      cardHeight: 190,
      isVertical: false),
  OtherPlayerConstants(
      top: 100,
      left: screenWidth - 500 - 240,
      width: 500,
      height: 120,
      cardHeight: 190,
      isVertical: false)
];

final fourPlayerPostitons = [];

final fivePlayerPostitons = [];
