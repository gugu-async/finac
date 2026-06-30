import 'package:finac/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LabelW extends StatelessWidget {
  final String textRight;
  final String textLeft;
  const LabelW({super.key, required this.textRight, required this.textLeft});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 8, left: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(textRight, style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: AppColors.grey3
          )),
          Text(
            textLeft,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
