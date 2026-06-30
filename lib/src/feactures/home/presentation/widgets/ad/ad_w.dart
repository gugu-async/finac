import 'package:finac/src/feactures/home/presentation/widgets/ad/ad_icon_w.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/core/theme/app_theme.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:finac/src/feactures/home/presentation/widgets/ad/ad_text_w.dart';

class AdW extends ConsumerWidget {
  const AdW({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationState = ref.watch(
      animationControllerProvider.select((it) => it.showAd),
    );
    return AnimatedOpacity(
      opacity: animationState ? 1 : 0,
      duration: Duration(milliseconds: 50),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 13,vertical: 15),
        padding: EdgeInsets.all(12),
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.15,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Theme.of(context).cardColor,
          boxShadow: [AppTheme.shadowBox(Theme.of(context).shadowColor)],
        ),
        child: Row(children: [Expanded(child: AdTextW()), AdIconW()]),
      ),
      onEnd:
          () => ref.read(animationControllerProvider.notifier).setShowAdText(),
    );
  }
}
