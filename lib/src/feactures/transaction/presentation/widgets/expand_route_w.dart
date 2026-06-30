import 'package:flutter/material.dart';

class ExpandRouteW extends PageRouteBuilder {
  final Widget child;
  final Offset startPosition;
  final Size startSize;

  ExpandRouteW({
    required this.child,
    required this.startPosition,
    required this.startSize,
  }) : super(
         transitionDuration: const Duration(milliseconds: 900),
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return Stack(
             children: [
               PositionedTransition(
                 rect:
                     RelativeRectTween(
                       begin: RelativeRect.fromLTRB(
                         startPosition.dx,
                         startPosition.dy,
                         MediaQuery.sizeOf(context).width -
                             startPosition.dx -
                             startSize.width,
                         MediaQuery.sizeOf(context).height -
                             startPosition.dy -
                             startSize.height,
                       ),
                       end: RelativeRect.fill,
                     ).animate(
                       CurvedAnimation(
                         parent: animation,
                         curve: Curves.easeInOut,
                       ),
                     ),
                 child: Material(
                   borderRadius: BorderRadius.circular(
                     8 * (1 - animation.value),
                   ),
                   color: Theme.of(context).primaryColor,
                   child: child,
                 ),
               ),
             ],
           );
         },
       );
}
