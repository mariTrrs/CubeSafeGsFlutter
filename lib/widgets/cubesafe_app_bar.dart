import 'package:flutter/material.dart';
import 'app_logo.dart';

class CubeSafeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackClick;

  const CubeSafeAppBar({
    super.key,
    this.actions,
    this.showBackButton = false,
    this.onBackClick,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF0D1B2A),
      centerTitle: true,
      title: const AppLogo(height: 36),
      automaticallyImplyLeading: false,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: onBackClick,
            )
          : null,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}