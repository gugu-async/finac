import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/feactures/data/local/recipients.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/circle_border_controller.dart';
import 'package:finac/src/feactures/transaction/presentation/screens/transaction_screen.dart';
import 'package:finac/src/core/router/router_animation.dart';

class ActionOption extends ConsumerWidget {
  final String icon;
  final String label;
  final String id;
  const ActionOption(this.icon, this.label, this.id, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationState = ref.watch(
      animationControllerProvider.select((s) => s.showMainOperations),
    );
    final showBorder = ref.watch(circleBorderProvider(id));
    return Column(
      children: [
        Stack(
          children: [
            AnimatedOpacity(
              opacity: showBorder ? 1.0 : 0,
              duration: const Duration(milliseconds: 220),
              child: Container(
                width: 58,
                height: 58,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: .circle,
                  border: .all(color: AppColors.white, width: 3),
                ),
              ),
            ),
            Positioned(
              left: 5,
              top: 5,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: .circular(30),
                  onTap: () async {
                    ref.read(circleBorderProvider(id).notifier).showBorder();
                    await Future.delayed(Duration(milliseconds: 560));
                    if (!context.mounted) return;
                    showRecipientModal(context);
                  },
                  child: AnimatedContainer(
                    duration: Duration(seconds: 1),
                    margin: .only(bottom: 3),
                    padding: animationState ? .all(10) : null,
                    height: animationState ? 48 : 0,
                    width: animationState ? 48 : 0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.white.withValues(alpha: 0.08),
                      // color: Colors.amber,
                    ),
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      icon,
                      colorFilter: .mode(AppColors.white, .srcIn),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        if (animationState) ...[
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: AppColors.white),
          ),
        ],
      ],
    );
  }
}

void showRecipientModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.85,
        minChildSize: 0.85,
        builder: ((context, scrollController) {
          return SafeArea(
            child: Container(
              padding: .all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: .only(
                  topLeft: .circular(30),
                  topRight: .circular(30),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    margin: .only(top: 5, bottom: 10),
                    width: 60,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: .circular(30),
                    ),
                  ),
                  Text(
                    "Send Money",
                    textAlign: .center,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium!.copyWith(fontWeight: .bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: .all(12.0),
                        child: SvgPicture.asset(
                          AppAssets.search,
                          colorFilter: .mode(AppColors.grey2, .srcIn),
                          height: 10,
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: .all(12.0),
                        child: SvgPicture.asset(
                          AppAssets.filter,
                          colorFilter: .mode(AppColors.grey2, .srcIn),
                          height: 10,
                        ),
                      ),
                      hintText: 'Search',
                    ),
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        ListView.builder(
                          padding: .only(top: 20, bottom: 60),
                          itemCount: Recipients.info.length,
                          itemBuilder: (BuildContext context, int index) {
                            var it = Recipients.info[index];
                            return Padding(
                              padding: .symmetric(vertical: 10, horizontal: 2),
                              child: GestureDetector(
                                onTap: () => Navigator.of(context).push(
                                  RouterAnimation.bottomToTop(
                                    TransactionScreen(item: it),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: .start,
                                  crossAxisAlignment: .start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: .circular(100),
                                      child: Image.asset(
                                        it.photo,
                                        height: 48,
                                        width: 48,
                                        fit: .cover,
                                      ),
                                    ),
                                    SizedBox(width: 18),
                                    Column(
                                      mainAxisAlignment: .start,
                                      crossAxisAlignment: .start,
                                      children: [
                                        Text(
                                          it.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(fontWeight: .bold),
                                        ),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              it.bankIcon,
                                              height: 13,
                                            ),
                                            SizedBox(width: 7),
                                            Text(
                                              it.bankName,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyMedium,
                                            ),
                                            Padding(
                                              padding: .symmetric(
                                                horizontal: 8,
                                              ),
                                              child: SvgPicture.asset(
                                                AppAssets.separator,
                                                colorFilter: .mode(
                                                  AppColors.grey2,
                                                  .srcIn,
                                                ),
                                                height: 5,
                                              ),
                                            ),
                                            Text(
                                              it.accountNumber,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.titleMedium,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),

                        Positioned.fill(
                          child: Align(
                            alignment: .bottomCenter,
                            child: Container(
                              padding: .all(13),
                              width: .infinity,
                              decoration: BoxDecoration(
                                borderRadius: .circular(8),
                                color: Theme.of(context).primaryColor,
                              ),
                              child: Text(
                                "New transfer",
                                textAlign: .center,
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(color: AppColors.white),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      );
    },
  );
}
