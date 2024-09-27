import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class WhiteBoard extends HookConsumerWidget {
  const WhiteBoard(
      {super.key,
      required this.top,
      required this.left,
      required this.width,
      required this.height,
      required this.color});
  final double top;
  final double left;
  final double width;
  final double height;
  final Color color;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Positioned(
        // top: 1080 - 200,
        // left: 1920 / 2 - 500,
        top: top,
        left: left,
        child: Container(
          // width: 1000,
          // height: 200,
          width: width,
          height: height,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 10,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              )
            ],
            border: Border.all(color: Colors.black),
            color: color,
            borderRadius: BorderRadius.circular(50),
          ),
        ));
  }
}
