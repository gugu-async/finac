import 'package:flutter/material.dart';
import 'package:finac/src/core/config/app_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/feactures/home/presentation/widgets/mainOperations/main_operations_w.dart';
import 'package:finac/src/core/presentation/animation_counter.dart';
import 'package:finac/src/feactures/home/presentation/widgets/listTransactions/list_transactions_w.dart';
import 'package:finac/src/feactures/home/presentation/widgets/perfil_bar_w.dart';
import 'package:finac/src/feactures/home/presentation/widgets/navigation_bar_views_w.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              width: double.infinity,
              height: double.infinity,
              color: Theme.of(context).primaryColor,
              child: Column(
                children: [
                  PerfilBarW(),
                  AnimationCounter(),
                  SizedBox(height: 5),
                  MainOperationsW(),
                ],
              ),
            ),
            ListTransactionsW(),
            NavigationBarViewsW(customAnimation: AppConfing.animatedNavBar),
          ],
        ),
      ),
    );
  }
}
