import 'package:finac/src/core/utils/state/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/core/presentation/slide_transition.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/core/config/app_config.dart';

class PerfilBarW extends ConsumerWidget {
  const PerfilBarW({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationState = ref.watch(
      animationControllerProvider.select((it) => it.showPerfil),
    );

    if (!animationState) {
      return SizedBox.shrink();
    }

    return SlideTransitionWidget(
      customAnimation: AppConfing.animatedPerfil,
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Opacity(
                opacity: 0.6,
                child: Text(
                  AppConfing.welcomeBack,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: AppColors.white),
                ),
              ),
              Text(
                'Tanjiro Kamado',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(color: AppColors.white),
              ),
            ],
          ),
          Row(
            spacing: 6,
            children: [
              Container(
                padding: .all(10),
                decoration: BoxDecoration(
                  shape: .circle,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: Color.fromARGB(255, 7, 105, 234),
                      offset: Offset(0, 1),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    SvgPicture.asset(
                      AppAssets.notification,
                      height: 19,
                      width: 19,
                      colorFilter: .mode(AppColors.grey, .srcIn),
                    ),
                    Positioned.fill(
                      child: Align(
                        alignment: .topRight,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: .circle,
                            color: AppColors.red,
                          ),
                          width: 9,
                          height: 9,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () => ref
                    .read(isDarkModeProvider.notifier)
                    .update((st) => st = !st),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: .circular(200),
                      child: Image.asset(
                        AppAssets.photo,
                        height: 40,
                        fit: .contain,
                      ),
                    ),
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          padding: .all(4),
                          decoration: BoxDecoration(
                            shape: .circle,
                            color: AppColors.blue,
                          ),
                          child: SvgPicture.asset(
                            AppAssets.security,
                            colorFilter: .mode(AppColors.white, .srcIn),
                            height: 11,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
