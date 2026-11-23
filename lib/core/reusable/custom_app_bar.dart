import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData? icon;
  final IconData? iconMenu;

  const CustomAppBar({
    super.key,
    required this.title,
    this.iconMenu,
    this.icon,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: kBackgroundColor,
      leading: iconMenu != null
          ? IconButton(
              icon: Icon(iconMenu),
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
            )
          : null,
      centerTitle: true,
      title: Text(title),
      actions: [
        if (icon != null)
          IconButton(
            icon: Icon(icon),
            onPressed: () {},
          ),
      ],
    );
  }
}
