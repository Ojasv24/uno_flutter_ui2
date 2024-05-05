// import 'package:flame/components.dart';
// import 'package:flutter/animation.dart';

// class Ball extends PositionComponent {
//   Ball({
//     required Vector2 position,
//     required Vector2 size,
//     required AnimationController animationController,
//   }) : super(
//           position: position,
//           size: size,
//           anchor: Anchor.center,
//         ) {
//     animationController.addStatusListener((status) {
//       if (status == AnimationStatus.completed) {
//         animationController.reverse();
//       } else if (status == AnimationStatus.dismissed) {
//         animationController.forward();
//       }
//     });
//     animation = Tween(begin: 0.0, end: 3.14159).animate(animationController);
//   }

//   late Animation<double> animation;
//   late AnimationController animationController;

//   @override
//   void update(double dt) {
//     super.update(dt);
//     position.x += 100 * dt;
//     if (position.x > width) {
//       position.x = 0;
//     }
//     animationController.forward();
//   }

//   void onTap() {
//     animationController.forward();
//   }
// }