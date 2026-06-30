import 'package:finac/src/feactures/menu/presentation/widgets/option_icon_animation_w.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:finac/src/core/assets/app_assets.dart';

class CustomItemMenuW extends StatelessWidget {
  final String mainIcon;
  final String title;
  final String? endIcon;
  const CustomItemMenuW({
    super.key,
    required this.mainIcon,
    required this.title,
    this.endIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        spacing: 10,
        children: [
          OptionIconAnimation(mainIcon),
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          RotatedBox(
            quarterTurns: 2,
            child: SvgPicture.asset(endIcon ?? AppAssets.arrowLeft, height: 13,colorFilter: .mode(Theme.of(context).iconTheme.color!, .srcIn),),
          ),
        ],
      ),
    );
  }
}
