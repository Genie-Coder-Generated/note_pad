import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_icon/reusable_icon.dart';

class AppDrawerItem extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final Color? iconColor;
  final String? route;
  final VoidCallback? onTap;
  final Widget? trailing;

  const AppDrawerItem({
    super.key,
    this.title,
    this.icon,
    this.iconColor,
    this.onTap,
    this.route,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return title != null
        ? InkWell(
            onTap: onTap ?? () => navigator.pushNamed(route ?? '/$title'),
            child: ListTile(
              title: Text(title!, style: AppTextStyles.titleSmLight.copyWith(color: Colors.white)),
              leading: icon != null
                  ? AppIcon(icon, color: iconColor ?? Colors.white)
                  : null,
              trailing: trailing,
            ),
          )
        : const SizedBox.shrink();
  }
}
