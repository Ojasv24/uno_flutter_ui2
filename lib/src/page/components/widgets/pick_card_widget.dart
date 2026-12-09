import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:uno_flutter_ui2/src/model/back_card_model.dart';
import 'package:uno_flutter_ui2/src/riverpod/constants/color_constants.dart';

class PickCardWidget extends StatelessWidget {
  const PickCardWidget({super.key});

  @override
  Widget build(
    BuildContext context,
  ) {
    return const RotationTransition(
      turns: AlwaysStoppedAnimation(-60 / 360),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 40),
            child: BackCardModel(
              height: 180,
              width: 110,
              color: blackCardsColor,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20),
            child: BackCardModel(
              height: 180,
              width: 110,
              color: blackCardsColor,
            ),
          ),
          BackCardModel(
            height: 180,
            width: 110,
            color: blackCardsColor,
          ),
          Padding(
            padding: EdgeInsets.all(28),
            child: RotatedBox(
                quarterTurns: 1,
                child: Material(
                    color: Colors.transparent,
                    child: Text(
                      "Pick Card",
                      style: TextStyle(fontSize: 28),
                    ))),
          ),
        ],
      ),
    );
  }
}
