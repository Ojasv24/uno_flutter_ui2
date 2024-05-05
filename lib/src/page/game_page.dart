// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:uno_flutter_ui2/schema.graphql.dart';
// import 'package:uno_flutter_ui2/src/graphql/subscription.graphql.dart';
// import 'package:uno_flutter_ui2/src/model/card_model.dart';
// import 'package:uno_flutter_ui2/src/riverpod/state_bloc.dart';

// class Gamepage extends HookConsumerWidget {
//   const Gamepage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(roomStateBlocProvider);
//     final stateNotifier = ref.watch(roomStateBlocProvider.notifier);

//     useEffect(() {
//       Future.microtask(() {
//         stateNotifier.startGame();
//       });
//       return null;
//     }, []);

//     final controller = useAnimationController(
//       duration: const Duration(seconds: 1),
//     );
//     return SafeArea(
//       child: AnimatedBuilder(
//           animation: controller,
//           builder: (context, child) {
//             return FittedBox(
//               fit: BoxFit.fill,
//               child: SizedBox(
//                 width: 1920,
//                 height: 1080,
//                 child: Stack(
//                   children: [
//                     Positioned(
//                         top: 200,
//                         left: 960 - 100,
//                         child: Container(
//                             color: Colors.amber, width: 100, height: 100)),
//                     for (var i = 0; i < state.topCard.length; i++) ...{
//                       Positioned(
//                           top: controller.value != 0
//                               ? (state.topCard[i].cardPostion.$1 *
//                                   controller.value)
//                               : state.topCard[i].cardPostion.$1,
//                           left: controller.value != 0
//                               ? (state.topCard[i].cardPostion.$2 *
//                                   controller.value)
//                               : state.topCard[i].cardPostion.$2,
//                           child: Transform.rotate(
//                               angle: state.topCard[i].cardRotaion,
//                               child: UnoCardModel(
//                                 card: state.topCard[i].card,
//                                 height: state.topCard[i].cardHeight,
//                               ))),
//                     },
//                     for (var i = 0; i < state.cards.length; i++)
//                       Positioned(
//                           top: (state.cards[i].cardPostion.$1),
//                           left: (state.cards[i].cardPostion.$2),
//                           // left: state.cards[i].cardPostion.$2,
//                           child: Transform.rotate(
//                               angle: state.cards[i].cardRotaion,
//                               child: UnoCardModel(
//                                 card: state.cards[i].card,
//                                 onPressed: () {
//                                   stateNotifier.removeCard(state.cards[i].key);
//                                 },
//                                 height: state.cards[i].cardHeight,
//                               ))),
//                   ],
//                 ),
//               ),
//             );
//           }),
//     );
//   }
// }
