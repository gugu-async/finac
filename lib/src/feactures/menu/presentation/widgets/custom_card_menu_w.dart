import 'package:finac/src/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomCardMenu extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const CustomCardMenu({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).cardColor,
        boxShadow: [AppTheme.shadowBox(Theme.of(context).shadowColor)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}
