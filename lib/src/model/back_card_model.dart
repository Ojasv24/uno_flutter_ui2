import 'package:flutter/material.dart';

class BackCardModel extends StatelessWidget {
  const BackCardModel({super.key, required this.height, required this.width});
  final double height;
  final double width;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular( height / 5),
        color: Colors.black,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(height / 10),
            color: const Color(0xFF252424),
          ),
        ),
      ),
    );
  }
}
