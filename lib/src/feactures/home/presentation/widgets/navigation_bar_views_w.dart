import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/core/presentation/slide_transition.dart';
import 'package:finac/src/feactures/home/presentation/screens/home_screen.dart';
import 'package:finac/src/feactures/home/presentation/state/option_navigation_provider.dart';
import 'package:finac/src/feactures/menu/presentation/screens/menu_screen.dart';
import 'package:finac/src/core/router/router_animation.dart';
import 'package:finac/src/feactures/data/local/menu_options.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';

class NavigationBarViewsW extends ConsumerWidget {
  final Map<String, dynamic> customAnimation;
  const NavigationBarViewsW({super.key, required this.customAnimation});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAnimation = ref.watch(
      animationControllerProvider.select((s) => s.showNavigationBar),
    );
    final optionNavigation = ref.watch(optionNavigationProvider);

    if (!stateAnimation) {
      return SizedBox.shrink();
    }
    return Positioned.fill(
      child: Align(
        alignment: .bottomCenter,
        child: SlideTransitionWidget(
          customAnimation: customAnimation,
          child: Container(
            color: Theme.of(context).navigationBarTheme.backgroundColor,
            width: .infinity,
            padding:  .symmetric(horizontal: 5),
            height: MediaQuery.sizeOf(context).height / 13,
            child: Row(
              mainAxisAlignment: .spaceAround,
              crossAxisAlignment: .center,
              children: MenuOptions.infoNav.map((it) {
                var optionColor = it.title == optionNavigation
                    ? Theme.of(context).primaryColor
                    : Theme.of(context).iconTheme.color!;
                return InkWell(
                  onTap: () {
                    ref
                        .read(optionNavigationProvider.notifier)
                        .update((st) => st = it.title);
                    if (it.title != optionNavigation) {
                      switch (it.title) {
                        case "Home":
                          ref
                              .read(animationControllerProvider.notifier)
                              .recoverValues();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HomeScreen(),
                            ),
                          );

                          break;
                        case "Account":
                          ref
                              .read(animationControllerProvider.notifier)
                              .showNavigationBar(false);
                          Navigator.of(context).pushReplacement(
                            RouterAnimation.bottomToTop(MenuScreen()),
                          );
                          break;
                      }
                    }
                  },
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: SvgPicture.asset(
                          it.icon,
                          colorFilter: .mode(
                            optionColor,
                            .srcIn,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        it.title,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall!.copyWith(color: optionColor),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
