import 'package:crypto/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class NavItem {
  const NavItem(this.icon, this.label);
  final IconData icon;
  final String label;
}

class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({super.key, required this.items, required this.index, required this.onTap});
  final List<NavItem> items;
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
        child: Container(
          height: 66,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF3A3A3D), Color(0xFF232325)],
            ),
            borderRadius: BorderRadius.circular(33),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 20, offset: const Offset(0, 8)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(items.length, (i) {
              final sel = i == index;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onTap(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  padding: EdgeInsets.symmetric(horizontal: sel ? 18 : 12, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: sel ? AppStyle.accentGradient : null,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(items[i].icon, size: 22, color: sel ? Colors.white : const Color(0xFFB9B9BE)),
                    if (sel) ...[
                      const SizedBox(width: 8),
                      Text(items[i].label, style: AppStyle.text(12, w: FontWeight.w700, color: Colors.white)),
                    ],
                  ]),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}