import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Crisp 54px top rail with a 1px hairline bottom border matching Mithaq Web topbar.
class MithaqTopBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final List<Widget>? actions;
  final bool showBack;
  final PreferredSizeWidget? bottom;

  const MithaqTopBar({
    super.key,
    required this.title,
    this.actions,
    this.showBack = false,
    this.bottom,
  });

  @override
  Size get preferredSize =>
      Size.fromHeight(54 + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBack,
      backgroundColor: AppColors.rail(context),
      titleSpacing: showBack ? 0 : 16,
      title: title,
      actions: actions,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1 + (bottom?.preferredSize.height ?? 0)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (bottom != null) bottom!,
            Divider(height: 1, thickness: 1, color: AppColors.border(context)),
          ],
        ),
      ),
    );
  }
}
