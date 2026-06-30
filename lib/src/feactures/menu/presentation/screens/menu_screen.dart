import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/feactures/menu/presentation/widgets/custom_card_menu_w.dart';
import 'package:finac/src/feactures/menu/presentation/widgets/custom_item_menu_w.dart';
import 'package:finac/src/feactures/home/presentation/widgets/navigation_bar_views_w.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/core/config/app_config.dart';
import 'package:finac/src/feactures/data/local/menu_options.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const .only(bottom: 90),
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  Padding(
                    padding: const .only(top: 8, bottom: 18),
                    child: Text(
                      AppConfing.account,
                      textAlign: .center,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: .bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: .circular(200),
                        child: Image.asset(
                          AppAssets.photo,
                          height: 70,
                          fit: .contain,
                        ),
                      ),
                      Positioned.fill(
                        child: Align(
                          alignment: .bottomRight,
                          child: Container(
                            padding: .all(6),
                            decoration: BoxDecoration(
                              shape: .circle,
                              color: AppColors.blue,
                            ),
                            child: SvgPicture.asset(
                              AppAssets.edit,
                              colorFilter: .mode(AppColors.white, .srcIn),
                              height: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Tanjiro Kamado",
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "example@mail.com",
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomCardMenu(
                    title: "Financial Overview",
                    children: MenuOptions.financialOverview
                        .map(
                          (it) => CustomItemMenuW(
                            mainIcon: it.icon,
                            title: it.title,
                          ),
                        )
                        .toList(),
                  ),
                  SizedBox(height: 20),
                  CustomCardMenu(
                    title: "Security Settings",
                    children: MenuOptions.securitySettings
                        .map(
                          (it) => CustomItemMenuW(
                            mainIcon: it.icon,
                            title: it.title,
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(child: NavigationBarViewsW(customAnimation: AppConfing.animatedNavBar2)),
        ],
      ),
    );
  }
}
