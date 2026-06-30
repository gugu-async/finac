import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/core/assets/app_assets.dart';
import 'package:finac/src/core/theme/app_colors.dart';
import 'package:finac/src/core/config/app_config.dart';
import 'package:finac/src/feactures/transaction/models/recipient_contact_model.dart';

class PersonalizedCard extends StatelessWidget {
  final RecipientContactModel? it;
  final bool showRecipient;
  final int? subtitleComponent;
  const PersonalizedCard({
    super.key,
    required this.it,
    required this.showRecipient,
    this.subtitleComponent = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .start,
      crossAxisAlignment: .center,
      children: [
        if (showRecipient) ...[
          ClipRRect(
            borderRadius: .circular(100),
            child: Image.asset(
              it!.photo,
              height: 48,
              width: 48,
              fit: BoxFit.cover,
            ),
          ),
        ] else ...[
          Container(
            padding: .all(14),
            decoration: BoxDecoration(shape: .circle, color: AppColors.blue),
            child: SvgPicture.asset(
              AppAssets.cards,
              height: 19,
              colorFilter: ColorFilter.mode(AppColors.white, .srcIn),
            ),
          ),
        ],
        SizedBox(width: 18),
        Expanded(
          child: Column(
            mainAxisAlignment: .start,
            crossAxisAlignment: .start,
            children: [
              Text(
                showRecipient ? it!.name : AppConfing.mainAccount,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(fontWeight: .bold),
              ),
              if (subtitleComponent == 0) ...[
                Row(
                  children: [
                    SvgPicture.asset(it!.bankIcon, height: 13),
                    SizedBox(width: 7),
                    Text(
                      it!.bankName,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Padding(
                      padding: .symmetric(horizontal: 8),
                      child: SvgPicture.asset(
                        AppAssets.separator,
                        colorFilter: .mode(AppColors.grey2, .srcIn),
                        height: 5,
                      ),
                    ),
                    Text(
                      it!.accountNumber,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ],
              if (subtitleComponent == 2) ...[
                Row(
                  children: [
                    SvgPicture.asset(it!.bankIcon, height: 13),
                    SizedBox(width: 7),
                    Text(
                      it!.bankName,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),

                Text(
                  it!.accountNumber,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
              if (subtitleComponent == 3) ...[
                Text(
                  "9231 2319 12",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ],
          ),
        ),
        Row(
          children: [
            SvgPicture.asset(
              AppAssets.edit,
              height: 15,
              colorFilter: .mode(Theme.of(context).hintColor, .srcIn),
            ),
            SizedBox(width: 5),
            Text(
              "Change",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Theme.of(context).hintColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
