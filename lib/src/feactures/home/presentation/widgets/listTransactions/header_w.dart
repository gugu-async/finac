import 'package:flutter/material.dart';
import 'package:finac/src/core/config/app_config.dart';

class HeaderW extends StatelessWidget {
  const HeaderW({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            AppConfing.transactions,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge!.copyWith(fontWeight: .bold),
          ),
        ),
        Text(
          AppConfing.seeAll,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Theme.of(context).hintColor,
          ),
        ),
        Icon(
          Icons.arrow_forward_ios_rounded,
          size: 10,
          color: Theme.of(context).hintColor,
        ),
      ],
    );
  }
}
