import 'package:flutter/material.dart';

import '../../core/theme/app_typography.dart';

class CgAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CgAppBar({
    required this.title,
    super.key,
    this.actions,
    this.leading,
    this.centerTitle = false,
  });

  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: AppTypography.h3.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      centerTitle: centerTitle,
      actions: actions,
      leading: leading,
      surfaceTintColor: Colors.transparent,
    );
  }
}
