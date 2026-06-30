import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:finac/src/feactures/menu/presentation/state/show_option_icon_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class OptionIconAnimation extends ConsumerStatefulWidget {
  final String icon;
  const OptionIconAnimation(this.icon, {super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OptionIconAnimationState();
}

class _OptionIconAnimationState extends ConsumerState<OptionIconAnimation> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(milliseconds: 500), () {
        ref
            .read(showOptionIconProvider.notifier)
            .update((state) => state = true);
      });
      ref.read(animationControllerProvider.notifier).toggleAnimations();
    });
  }

  @override
  Widget build(BuildContext context) {
    var showOptionIcon = ref.watch(showOptionIconProvider);
    return AnimatedContainer(
      duration: Duration(seconds: 1),
      margin: const EdgeInsets.only(bottom: 3),
      padding: showOptionIcon ? EdgeInsets.all(9) : null,
      height: showOptionIcon ? 48 : 0,
      width: showOptionIcon ? 48 : 0,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).highlightColor,
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(
        widget.icon,
        height: 20,
        colorFilter: ColorFilter.mode(AppColors.blue, BlendMode.srcIn),
      ),
    );
  }
}
