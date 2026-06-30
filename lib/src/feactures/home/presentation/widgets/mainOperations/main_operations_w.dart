import 'package:flutter/material.dart';
import 'package:finac/src/core/presentation/action_option.dart';
import 'package:finac/src/core/assets/app_assets.dart';

class MainOperationsW extends StatelessWidget {
  const MainOperationsW({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 20,
      children: [
        ActionOption(AppAssets.send, 'Send',"1"),
        ActionOption(AppAssets.withdraw, 'Withdraw',"2"),
        ActionOption(AppAssets.invest, 'Invest',"3"),
        ActionOption(AppAssets.add, 'Add',"4"),
      ],
    );
  }
}
