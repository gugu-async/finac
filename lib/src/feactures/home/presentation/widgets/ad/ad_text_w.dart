import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';

class AdTextW extends ConsumerWidget {
  const AdTextW({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showAdTextState = ref.watch(
      animationControllerProvider.select((s) => s.showAdText),
    );
    return showAdTextState ? AnimationAdText() : SizedBox.shrink();
  }
}

class AnimationAdText extends ConsumerStatefulWidget {
  const AnimationAdText({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdTextWState();
}

class _AdTextWState extends ConsumerState<AnimationAdText>
    with TickerProviderStateMixin {
  late Animation<Offset> animation;
  late SlideTextController controller;

  @override
  void initState() {
    super.initState();

    // Despues del primer build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(slideTextProvider(this).notifier);
      notifier.start();
    });
  }

  @override
  Widget build(BuildContext context) {
    final animation = ref.watch(slideTextProvider(this));
    return Column(
      mainAxisAlignment: .center,
      children: [
        SlideTransition(
          position: animation,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Weekly spending: \$320',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(fontWeight: .bold),
              ),
              Text(
                'You\'re staying right on track with your weekly budget.',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SlideTextController extends StateNotifier<Animation<Offset>> {
  late final AnimationController _controller;
  final Ref ref;

  SlideTextController(this.ref, TickerProvider vsync)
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
        ref.read(animationControllerProvider.notifier).setShowAdIcon();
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

final slideTextProvider = StateNotifierProvider.autoDispose
    .family<SlideTextController, Animation<Offset>, TickerProvider>(
      (ref, vsync) => SlideTextController(ref, vsync),
    );
