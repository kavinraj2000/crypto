import 'package:crypto/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar.home({
    super.key,
    this.greeting = 'Good morning!',
    this.name = 'Sajibur Rahman',
    this.onSearch,
    this.onBell,
    this.onMenu,
  })  : title = null,
        onBack = null,
        isHome = true,
        dark = false;

  const CommonAppBar.detail({
    super.key,
    required this.title,
    this.onBack,
    this.onMenu,
    this.dark = true,
  })  : greeting = '',
        name = '',
        onSearch = null,
        onBell = null,
        isHome = false;

  final bool isHome;
  final bool dark;
  final String greeting, name;
  final String? title;
  final VoidCallback? onSearch, onBell, onBack, onMenu;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: isHome ? _home() : _detail(context),
        ),
      ),
    );
  }

  Widget _home() => Row(children: [
        _Circle(icon: Icons.menu_rounded, onTap: onMenu),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: AppStyle.text(11, color: AppStyle.muted)),
              Text(name, style: AppStyle.text(15, w: FontWeight.w700)),
            ],
          ),
        ),
        _Circle(icon: Icons.search, onTap: onSearch),
        const SizedBox(width: 8),
        Stack(clipBehavior: Clip.none, children: [
          _Circle(icon: Icons.notifications_none_rounded, onTap: onBell),
          Positioned(
            right: 10,
            top: 10,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(color: AppStyle.accent, shape: BoxShape.circle),
            ),
          ),
        ]),
        const SizedBox(width: 8),
        const CircleAvatar(
          radius: 20,
          backgroundColor: AppStyle.accentSoft,
          child: Icon(Icons.person, color: AppStyle.accent),
        ),
      ]);

  Widget _detail(BuildContext context) => Row(children: [
        _Circle(
          icon: Icons.arrow_back_ios_new_rounded,
          size: 16,
          dark: dark,
          onTap: onBack ?? () => Navigator.of(context).maybePop(),
        ),
        Expanded(
          child: Center(
            child: Text(
              title ?? '',
              style: AppStyle.text(16, w: FontWeight.w600, color: dark ? Colors.white : AppStyle.ink),
            ),
          ),
        ),
        _Circle(icon: Icons.more_horiz_rounded, dark: dark, onTap: onMenu),
      ]);
}

class _Circle extends StatelessWidget {
  const _Circle({required this.icon, this.onTap, this.size = 20, this.dark = false});
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final bool dark;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: dark ? Colors.white.withValues(alpha: 0.08) : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: dark ? AppStyle.strokeDark : AppStyle.stroke),
          ),
          child: Icon(icon, size: size, color: dark ? Colors.white : AppStyle.ink),
        ),
      );
}