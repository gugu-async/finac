import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class SlideProfileController extends StateNotifier<Animation<Offset>> {
  late final AnimationController _controller;
  final Ref ref;

  SlideProfileController(this.ref, TickerProvider vsync)
    : super(const AlwaysStoppedAnimation(Offset.zero)) {
    _controller = AnimationController(
      vsync: vsync,
      duration: const Duration(seconds: 1),
    );

    final animation = Tween<Offset>(
      begin: const Offset(-1.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    state = animation;
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        ref
            .read(animationControllerProvider.notifier)
            .setShowBoxListTransactions();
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

final slideProfilProvider = StateNotifierProvider.autoDispose
    .family<SlideProfileController, Animation<Offset>, TickerProvider>(
      (ref, vsync) => SlideProfileController(ref, vsync),
    );
