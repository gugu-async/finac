import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/feactures/home/presentation/state/show_money_provider.dart';
import 'package:finac/src/core/utils/app_utils.dart';
import 'package:finac/src/core/config/app_config.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';

class AnimationCounter extends ConsumerStatefulWidget {
  const AnimationCounter({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AnimationCounterState();
}

class _AnimationCounterState extends ConsumerState<AnimationCounter> {
  @override
  Widget build(BuildContext context) {
    final animationState = ref.watch(
      animationControllerProvider.select((s) => s.showCounter),
    );
    return animationState ? Counter() : SizedBox.shrink();
  }
}

class Counter extends ConsumerStatefulWidget {
  const Counter({super.key});

  @override
  ConsumerState<Counter> createState() => _CounterState();
}

class _CounterState extends ConsumerState<Counter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<int> _countAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 1, curve: Curves.easeIn),
    );

    _countAnimation = IntTween(
      begin: 0,
      end: 20000,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        ref.read(animationControllerProvider.notifier).setShowMainOperations();
        ref.read(animationControllerProvider.notifier).setShowAd();
      }
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final value = _countAnimation.value;

          return Column(
            children: [
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    ref.watch(showMoneyProvider)
                        ? '\$${AppUtils().moneyFormatter(value)}'
                        : '\$*********',
                    style: Theme.of(
                      context,
                    ).textTheme.displaySmall!.copyWith(color: AppColors.white),
                  ),
                  SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      ref.read(showMoneyProvider.notifier).update((s) => !s);
                    },
                    child: SvgPicture.asset(
                      ref.watch(showMoneyProvider)
                          ? AppAssets.noShow
                          : AppAssets.show,
                      colorFilter: .mode(AppColors.white, .srcIn),
                      height: ref.watch(showMoneyProvider) ? 16 : 20,
                    ),
                  ),
                ],
              ),
              Text(
                AppConfing.accountBalance,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(color: AppColors.white),
              ),
            ],
          );
        },
      ),
    );
  }
}
