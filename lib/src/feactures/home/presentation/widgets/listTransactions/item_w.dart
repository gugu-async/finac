import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/feactures/home/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ItemW extends StatelessWidget {
  final TransactionModel it;
  const ItemW({super.key, required this.it});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .only(bottom: 13),
      child: Row(
        mainAxisAlignment: .start,
        children: [
          Container(
            height: 40,
            width: 40,
            padding: .all(9),
            margin: .only(right: 10),
            decoration: BoxDecoration(
              color: Colors.blueGrey[50],
              shape: .circle,
            ),
            child: SvgPicture.asset(it.icon),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  it.title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(fontWeight: .bold),
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
                Text(
                  it.timeDate,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: AppColors.grey2),
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
              ],
            ),
          ),
          Text(
            it.amount < 0
                ? '-\$ ${it.amount.toString().replaceAll("-", "")}'
                : '+\$ ${it.amount}',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: it.amount < 0 ? AppColors.red : AppColors.green,
              fontWeight: .bold,
            ),
          ),
        ],
      ),
    );
  }
}
