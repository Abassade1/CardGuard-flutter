import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class CgAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CgAppBar({
    required this.title,
    super.key,
    this.actions,
    this.leading,
    this.centerTitle = true,
  });

  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AppBar(
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.white : AppColors.gray900,
            ),
      ),
      centerTitle: centerTitle,
      actions: actions,
      leading: leading,
      surfaceTintColor: Colors.transparent,
    );
  }
}
