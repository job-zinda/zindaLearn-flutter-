import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_textstyle.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool centerTitle;
  final bool showBack;

  const AppAppBar({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = false,
    this.showBack = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBack,
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: centerTitle,
      title: Text(title, style: AppTextStyles.heading),
      actions: actions,
    );
  }
}
