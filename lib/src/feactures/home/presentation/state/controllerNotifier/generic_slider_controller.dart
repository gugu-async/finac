import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/core/config/app_config.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:flutter_riverpod/legacy.dart';

class GenericSliderController extends StateNotifier<Animation<Offset>> {
  late final AnimationController _controller;
  final Ref ref;
  GenericSliderController(
    this.ref,
    TickerProvider vsync,
    Map<String, dynamic> customAnimation,
  ) : super(const AlwaysStoppedAnimation(Offset.zero)) {
    _controller = AnimationController(
      vsync: vsync,
      duration: Duration(milliseconds: customAnimation["milliseconds"] ?? 1000),
    );

    final animation =
        Tween<Offset>(
          begin: customAnimation["begin"],
          end: customAnimation["end"] ?? Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: customAnimation["curve"] ?? Curves.easeOut,
          ),
        );

    state = animation;
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {

        switch (customAnimation["showNextComponent"].toString()) {
          case AppConfing.showPerfil:
            ref.read(animationControllerProvider.notifier).setShowPerfil();
            break;
          case AppConfing.showBoxListTransactions:
            ref
                .read(animationControllerProvider.notifier)
                .setShowBoxListTransactions();
            break;
          case AppConfing.showListTransactions:
            ref
                .read(animationControllerProvider.notifier)
                .setShowListTransactions();
                   ref
                .read(animationControllerProvider.notifier)
                .setShowCounter();
            break;
          default:
        }
      }
    });
  }

  void start() {
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
