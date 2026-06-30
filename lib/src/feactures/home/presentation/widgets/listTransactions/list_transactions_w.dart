import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/core/presentation/slide_transition.dart';
import 'package:finac/src/core/config/app_config.dart';
import 'package:finac/src/feactures/home/presentation/widgets/ad/ad_w.dart';
import 'package:finac/src/core/theme/app_theme.dart';
import 'package:finac/src/feactures/data/local/transactions.dart';
import 'package:finac/src/feactures/home/models/transaction_model.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:finac/src/feactures/home/presentation/widgets/listTransactions/header_w.dart';
import 'package:finac/src/feactures/home/presentation/widgets/listTransactions/item_w.dart';

class ListTransactionsW extends ConsumerWidget {
  const ListTransactionsW({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final animationState = ref.watch(animationControllerProvider);

    if (!animationState.showBoxListTransactions) {
      return SizedBox.shrink();
    }
    return Positioned.fill(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SlideTransitionWidget(
          customAnimation: AppConfing.animatedBoxListTransactions,
          child: Container(
            color:Theme.of(context).scaffoldBackgroundColor,
            width: .infinity,
            height: MediaQuery.sizeOf(context).height * 0.58,
            child: Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: .start,
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.3,
                  child: Stack(
                    children: [
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      Positioned.fill(
                        child: Align(
                          alignment: .topCenter,
                          child: Padding(
                            padding: .symmetric(horizontal: 13),
                            child: Container(
                              height: 210,
                              padding: .all(12),
                              decoration: BoxDecoration(
                                borderRadius: .circular(15),
                                color: Theme.of(context).cardColor,
                                boxShadow: [AppTheme.shadowBox(Theme.of(context).shadowColor)],
                              ),
                              child: Column(
                                children: [
                                  HeaderW(),
                                  SizedBox(height: 10),
                                  !animationState.showListTransactions
                                      ? SizedBox()
                                      : Expanded(
                                          child: ListView.builder(
                                            itemCount: Transactions.info.length,
                                            itemBuilder:
                                                (
                                                  BuildContext context,
                                                  int index,
                                                ) {
                                                  TransactionModel it =
                                                      Transactions.info[index];

                                                  return TweenAnimationBuilder(
                                                    tween: Tween<double>(
                                                      begin: 300,
                                                      end: 0,
                                                    ),
                                                    duration: Duration(
                                                      milliseconds:
                                                          800 + (index * 100),
                                                    ),
                                                    curve: Curves.easeOutCubic,
                                                    builder:
                                                        (
                                                          context,
                                                          double value,
                                                          child,
                                                        ) {
                                                          return Transform.translate(
                                                            offset: Offset(
                                                              0,
                                                              value,
                                                            ),
                                                            child: child,
                                                          );
                                                        },
                                                    child: ItemW(it: it),
                                                  );
                                                },
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AdW(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
