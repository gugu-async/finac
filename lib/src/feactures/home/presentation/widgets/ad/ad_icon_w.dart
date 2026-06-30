import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';

class AdIconW extends ConsumerWidget {
  const AdIconW({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationState = ref.watch(
      animationControllerProvider.select((it) => it.showAdIcon),
    );
    return AnimatedContainer(
      duration: Duration(seconds:1),
      height: animationState ? 72 : 0,
      width: animationState ? 72 : 0,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(8),
      onEnd: ref.read(animationControllerProvider.notifier).setShowCounter,
      child: SvgPicture.asset(AppAssets.money,colorFilter: .mode(AppColors.white, 
      .srcIn),),
    );
  }
}
