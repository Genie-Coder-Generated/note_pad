import 'package:app_style/app_style.dart';
import 'package:flutter/material.dart';

class TitleWithIconView extends StatelessWidget {
  const TitleWithIconView(
      {super.key,
      required this.title,
      this.icon,
      this.iconSize,
      this.iconBgRadius});

  final String title;
  final IconData? icon;
  final double? iconSize;
  final double? iconBgRadius;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
            radius: iconBgRadius ?? 12,
            backgroundColor: Colors.black12,
            child: Icon(
              color: Theme.of(context).colorScheme.primary,
              icon ?? Icons.groups_outlined,
              size: iconSize ?? 14,
            )),
        const SizedBox(width: 8),
        Expanded(
          child: Text(title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.titleSmall),
        ),
      ],
    );
  }
}
