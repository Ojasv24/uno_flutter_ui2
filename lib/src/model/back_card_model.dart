import 'package:flutter/material.dart';
import 'package:uno_flutter_ui2/src/model/uno_colors.dart';

class BackCardModel extends StatelessWidget {
  const BackCardModel(
      {super.key,
      required this.height,
      required this.width,
      required this.color});
  final double height;
  final double width;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(height / 5),
        color: Colors.black,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: AnimatedContainer(
          duration: Durations.medium4,
          decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(height / 10),
              color: color),
        ),
      ),
    );
  }
}
