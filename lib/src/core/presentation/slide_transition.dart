import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/feactures/home/presentation/state/generic_slider_provider.dart';

class SlideTransitionWidget extends ConsumerStatefulWidget {
  final Map<String, dynamic> customAnimation;
  final Widget child;

  const SlideTransitionWidget({
    super.key,
    required this.customAnimation,
    required this.child,
  });

  @override
  ConsumerState<SlideTransitionWidget> createState() =>
      _SlideTransitionWidgetState();
}

class _SlideTransitionWidgetState extends ConsumerState<SlideTransitionWidget>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();

    final provider = genericSliderControllerProvider((
      this,
      widget.customAnimation,
    ));
    final notifier = ref.read(provider.notifier);

    // Disparar animación al inicio
    notifier.start();
  }

  @override
  Widget build(BuildContext context) {
    // Recomiendo usar watch si quieres animación reactiva a cambios (opcional)
    final animation = ref.watch(
      genericSliderControllerProvider((this, widget.customAnimation)),
    );

    return SlideTransition(position: animation, child: widget.child);
  }
}
